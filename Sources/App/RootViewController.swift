import UIKit
import WebKit

final class RootViewController: UIViewController, WKNavigationDelegate, WKUIDelegate, NetMirrorHostDelegate {
    private var activeHomeUrl: URL = BootstrapResolver.fallbackHomeUrl
    private let staleCookieToken = "1e004325b9ede3cb0e3a563eff057331"
    // Exact server-required UA format discovered from Android bundle: must include Android + " /OS.Gatu v3.1"
    private let netMirrorUserAgent = "Mozilla/5.0 (Linux; Android 15; Pixel Tablet) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 /OS.Gatu v3.1"

    private var webView: WKWebView!
    private var localServer: LocalMediaServer!
    private var downloadEngine: DownloadEngine!
    private var bridge: NetMirrorBridge!

    private var isInVideoPlayer = false
    private var isLandscapeLocked = false
    private var preferredRefreshHz: Int = 0 // 0 = ProMotion VRR
    private var refreshDisplayLink: CADisplayLink?
    private weak var toastView: UIView?
    private var cachedEnhancerSource: String?

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    override var prefersHomeIndicatorAutoHidden: Bool {
        return isInVideoPlayer
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 18.0 / 255.0, green: 18.0 / 255.0, blue: 20.0 / 255.0, alpha: 1.0)

        setupBackend()
        setupWebView()
        setupEdgeBackGesture()
        clearStaleSessionCookieAndLoad()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
            let isDark = hostIsSystemDarkMode()
            let js = "window.__NM_IOS_DARK__=\(isDark ? "true" : "false");if(typeof window.__NM_APPLY_SYS_THEME__==='function')window.__NM_APPLY_SYS_THEME__(\(isDark ? "true" : "false"));"
            webView?.evaluateJavaScript(js, completionHandler: nil)
        }
    }

    // MARK: - Setup

    private func setupBackend() {
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        let dlRoot = appSupport.appendingPathComponent("NetMirrorDownloads", isDirectory: true)
        let webAssetsUrl = Bundle.main.resourceURL?.appendingPathComponent("WebAssets", isDirectory: true)

        localServer = LocalMediaServer(downloadsRootDir: dlRoot, webAssetsDir: webAssetsUrl)
        try? localServer.start()

        downloadEngine = DownloadEngine(rootDir: dlRoot, server: localServer)
        bridge = NetMirrorBridge(downloadEngine: downloadEngine, server: localServer, host: self)

        if let prefsData = bridge.dispatch(method: "getUiPrefs", args: []) as? String,
           let jsonData = prefsData.data(using: .utf8),
           let obj = try? JSONSerialization.jsonObject(with: jsonData) as? [String: Any],
           let hz = obj["refreshRate"] as? Int {
            preferredRefreshHz = hz
        }
    }

    private func setupWebView() {
        let controller = WKUserContentController()

        let shimSource = NetMirrorBridge.generateDocumentStartShimScript(isDarkMode: hostIsSystemDarkMode())
        let shimScript = WKUserScript(source: shimSource, injectionTime: .atDocumentStart, forMainFrameOnly: false)
        controller.addUserScript(shimScript)

        cachedEnhancerSource = loadEnhancerScript()
        if let enhancerSource = cachedEnhancerSource {
            let enhancerScript = WKUserScript(source: enhancerSource, injectionTime: .atDocumentEnd, forMainFrameOnly: true)
            controller.addUserScript(enhancerScript)
        }

        let config = WKWebViewConfiguration()
        config.userContentController = controller
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.allowsPictureInPictureMediaPlayback = true
        config.preferences.javaScriptCanOpenWindowsAutomatically = true
        config.defaultWebpagePreferences.preferredContentMode = .mobile
        config.websiteDataStore = .default()

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.customUserAgent = netMirrorUserAgent
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = false // Handled via Android-parity edge gesture + __NM_HANDLE_NATIVE_BACK__
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 18.0 / 255.0, green: 18.0 / 255.0, blue: 20.0 / 255.0, alpha: 1.0)
        webView.scrollView.backgroundColor = webView.backgroundColor
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.bounces = true

        if #available(iOS 16.4, *) {
            webView.isInspectable = true
        }

        view.addSubview(webView)
        applyRefreshRate(preferredRefreshHz)
    }

    private func setupEdgeBackGesture() {
        let edgePan = UIScreenEdgePanGestureRecognizer(target: self, action: #selector(handleLeftEdgeSwipe(_:)))
        edgePan.edges = .left
        view.addGestureRecognizer(edgePan)
    }

    @objc private func handleLeftEdgeSwipe(_ gesture: UIScreenEdgePanGestureRecognizer) {
        guard gesture.state == .recognized else { return }
        webView.evaluateJavaScript("typeof window.__NM_HANDLE_NATIVE_BACK__ === 'function' ? Boolean(window.__NM_HANDLE_NATIVE_BACK__()) : false") { [weak self] res, _ in
            guard let self = self else { return }
            let handled = (res as? Bool) ?? false
            if !handled && self.webView.canGoBack {
                self.webView.goBack()
            }
        }
    }

    private func loadEnhancerScript() -> String? {
        let url = Bundle.main.url(forResource: "enhancer", withExtension: "js", subdirectory: "WebAssets")
            ?? Bundle.main.url(forResource: "enhancer", withExtension: "js")
        guard let url = url else { return nil }
        return try? String(contentsOf: url, encoding: .utf8)
    }

    private func clearStaleSessionCookieAndLoad() {
        let store = webView.configuration.websiteDataStore.httpCookieStore
        store.getAllCookies { [weak self] cookies in
            guard let self = self else { return }
            let stale = cookies.filter { cookie in
                (cookie.domain.contains("net5") || cookie.domain.contains("net7")) && cookie.value.contains(self.staleCookieToken)
            }
            let group = DispatchGroup()
            for cookie in stale {
                group.enter()
                store.delete(cookie) { group.leave() }
            }
            group.notify(queue: .main) {
                self.resolveBootstrapAndLoad()
            }
        }
    }

    private func resolveBootstrapAndLoad() {
        if !downloadEngine.isOnline() {
            loadOfflinePage()
            return
        }
        BootstrapResolver.resolveHomeUrl { [weak self] resolved in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.activeHomeUrl = resolved
                self.loadHomeUrl(resolved)
            }
        }
    }

    private func loadHomeUrl(_ url: URL) {
        var req = URLRequest(url: url)
        req.cachePolicy = .useProtocolCachePolicy
        req.setValue("", forHTTPHeaderField: "X-Requested-With")
        webView.load(req)
    }

    private func loadOfflinePage() {
        let base = localServer.baseUrl
        guard !base.isEmpty, let url = URL(string: "\(base)/offline.html") else { return }
        webView.load(URLRequest(url: url))
    }

    // MARK: - WKUIDelegate (Sync JS Bridge via prompt sentinel)

    func webView(
        _ webView: WKWebView,
        runJavaScriptTextInputPanelWithPrompt prompt: String,
        defaultText: String?,
        initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping (String?) -> Void
    ) {
        if let encoded = bridge.handlePromptPayload(prompt) {
            completionHandler(encoded)
            return
        }
        let alert = UIAlertController(title: nil, message: prompt, preferredStyle: .alert)
        alert.addTextField { tf in tf.text = defaultText }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in completionHandler(nil) })
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler(alert.textFields?.first?.text) })
        present(alert, animated: true)
    }

    func webView(
        _ webView: WKWebView,
        runJavaScriptAlertPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping () -> Void
    ) {
        let alert = UIAlertController(title: "NetMirror", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler() })
        present(alert, animated: true)
    }

    func webView(
        _ webView: WKWebView,
        runJavaScriptConfirmPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping (Bool) -> Void
    ) {
        let alert = UIAlertController(title: "NetMirror", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in completionHandler(false) })
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler(true) })
        present(alert, animated: true)
    }

    func webView(
        _ webView: WKWebView,
        createWebViewWith configuration: WKWebViewConfiguration,
        for navigationAction: WKNavigationAction,
        windowFeatures: WKWindowFeatures
    ) -> WKWebView? {
        if let url = navigationAction.request.url, isAllowedAppOrigin(url) {
            webView.load(navigationAction.request)
        }
        return nil
    }

    // MARK: - WKNavigationDelegate

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        guard let url = navigationAction.request.url else {
            decisionHandler(.allow)
            return
        }
        let scheme = (url.scheme ?? "").lowercased()
        if scheme != "http" && scheme != "https" && scheme != "about" && scheme != "blob" && scheme != "data" {
            decisionHandler(.cancel)
            return
        }
        if navigationAction.targetFrame?.isMainFrame == true,
           let host = url.host?.lowercased(),
           host.contains("github.com") {
            UIApplication.shared.open(url)
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationResponse: WKNavigationResponse,
        decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void
    ) {
        if navigationResponse.isForMainFrame,
           let http = navigationResponse.response as? HTTPURLResponse,
           http.statusCode == 403 || http.statusCode >= 500,
           http.url?.host != "127.0.0.1" {
            decisionHandler(.cancel)
            loadOfflinePage()
            return
        }
        decisionHandler(.allow)
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        // Authoritative Android-parity safeguard in case a SPA/sub-navigation missed atDocumentEnd
        webView.evaluateJavaScript("Boolean(window.__NM_ENHANCED__)") { [weak self] res, _ in
            guard let self = self else { return }
            let active = (res as? Bool) ?? false
            if !active, let js = self.cachedEnhancerSource {
                self.webView.evaluateJavaScript(js, completionHandler: nil)
            } else if active {
                self.webView.evaluateJavaScript("if(typeof window.__NM_REASSERT__==='function')window.__NM_REASSERT__();", completionHandler: nil)
            }
        }
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        let nsErr = error as NSError
        if nsErr.code == NSURLErrorCancelled { return }
        if let curHost = webView.url?.host, curHost == "127.0.0.1" { return }
        if !downloadEngine.isOnline() || nsErr.domain == NSURLErrorDomain {
            loadOfflinePage()
        }
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        let nsErr = error as NSError
        if nsErr.code == NSURLErrorCancelled { return }
        if let curHost = webView.url?.host, curHost == "127.0.0.1" { return }
        if !downloadEngine.isOnline() {
            loadOfflinePage()
        }
    }

    private func isAllowedAppOrigin(_ url: URL) -> Bool {
        guard let host = url.host?.lowercased() else { return false }
        let activeHost = activeHomeUrl.host?.lowercased() ?? "net52.cc"
        return host == activeHost || host.hasSuffix(".\(activeHost)") || host.contains("net5") || host.contains("netmirror") || host == "127.0.0.1" || host == "localhost"
    }

    // MARK: - NetMirrorHostDelegate

    func hostExitApp() {
        DispatchQueue.main.async {
            UIApplication.shared.perform(NSSelectorFromString("suspend"))
        }
    }

    func hostDownloadUpdate(url: String) {
        guard let parsed = URL(string: url),
              let scheme = parsed.scheme?.lowercased(),
              scheme == "https" || scheme == "http" else { return }
        DispatchQueue.main.async {
            UIApplication.shared.open(parsed)
        }
    }

    func hostShareText(_ text: String) {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let ac = UIActivityViewController(activityItems: [clean], applicationActivities: nil)
            if let pop = ac.popoverPresentationController {
                pop.sourceView = self.view
                pop.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 1, height: 1)
                pop.permittedArrowDirections = []
            }
            self.present(ac, animated: true)
        }
    }

    func hostIsSystemDarkMode() -> Bool {
        return traitCollection.userInterfaceStyle == .dark
    }

    func hostEnterVideoPlayer() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.isInVideoPlayer = true
            self.setNeedsUpdateOfHomeIndicatorAutoHidden()
        }
    }

    func hostExitVideoPlayer() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.isInVideoPlayer = false
            self.isLandscapeLocked = false
            self.setOrientationMask(.all)
            self.setNeedsUpdateOfHomeIndicatorAutoHidden()
        }
    }

    func hostToggleVideoOrientation() -> Bool {
        isLandscapeLocked.toggle()
        let mask: UIInterfaceOrientationMask = isLandscapeLocked ? .landscape : .portrait
        DispatchQueue.main.async { [weak self] in
            self?.setOrientationMask(mask)
        }
        return isLandscapeLocked
    }

    private func setOrientationMask(_ mask: UIInterfaceOrientationMask) {
        if let appDel = UIApplication.shared.delegate as? AppDelegate {
            appDel.orientationLock = mask
        }
        if #available(iOS 16.0, *), let scene = view.window?.windowScene {
            scene.requestGeometryUpdate(.iOS(interfaceOrientations: mask)) { _ in }
            setNeedsUpdateOfSupportedInterfaceOrientations()
        } else {
            UIViewController.attemptRotationToDeviceOrientation()
        }
    }

    func hostGetCurrentRefreshRate() -> Int {
        if preferredRefreshHz > 0 { return preferredRefreshHz }
        return UIScreen.main.maximumFramesPerSecond
    }

    func hostGetSupportedRefreshRatesJson() -> String {
        let maxFps = UIScreen.main.maximumFramesPerSecond
        var rates = [60]
        if maxFps >= 90 && maxFps < 120 { rates.append(90) }
        if maxFps >= 120 { rates.append(120) }
        guard let data = try? JSONSerialization.data(withJSONObject: rates, options: []),
              let str = String(data: data, encoding: .utf8) else {
            return "[60]"
        }
        return str
    }

    func hostSetRefreshRate(_ hz: Int) -> Bool {
        preferredRefreshHz = hz
        DispatchQueue.main.async { [weak self] in
            self?.applyRefreshRate(hz)
        }
        return true
    }

    private func applyRefreshRate(_ hz: Int) {
        refreshDisplayLink?.invalidate()
        refreshDisplayLink = nil
        // 0 = Adaptive ProMotion VRR: release any forced CADisplayLink so iOS scales 10Hz-120Hz cleanly
        guard hz > 0 else { return }
        let link = CADisplayLink(target: self, selector: #selector(noopDisplayTick))
        let maxFps = Float(UIScreen.main.maximumFramesPerSecond)
        let target = min(Float(hz), maxFps)
        if #available(iOS 15.0, *) {
            let minRate: Float = hz >= 120 ? min(80.0, target) : min(30.0, target)
            link.preferredFrameRateRange = CAFrameRateRange(minimum: minRate, maximum: target, preferred: target)
        }
        link.add(to: .main, forMode: .common)
        refreshDisplayLink = link
    }

    @objc private func noopDisplayTick() {}

    func hostShowToast(_ message: String) {
        let clean = message.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.toastView?.removeFromSuperview()

            let pill = UIVisualEffectView(effect: UIBlurEffect(style: .systemChromeMaterialDark))
            pill.layer.cornerRadius = 18
            pill.clipsToBounds = true
            pill.layer.borderWidth = 0.75
            pill.layer.borderColor = UIColor.white.withAlphaComponent(0.22).cgColor
            pill.translatesAutoresizingMaskIntoConstraints = false
            pill.alpha = 0

            let label = UILabel()
            label.text = clean
            label.textColor = .white
            label.font = .systemFont(ofSize: 13.5, weight: .semibold)
            label.numberOfLines = 2
            label.textAlignment = .center
            label.translatesAutoresizingMaskIntoConstraints = false

            pill.contentView.addSubview(label)
            self.view.addSubview(pill)

            NSLayoutConstraint.activate([
                label.topAnchor.constraint(equalTo: pill.contentView.topAnchor, constant: 10),
                label.bottomAnchor.constraint(equalTo: pill.contentView.bottomAnchor, constant: -10),
                label.leadingAnchor.constraint(equalTo: pill.contentView.leadingAnchor, constant: 18),
                label.trailingAnchor.constraint(equalTo: pill.contentView.trailingAnchor, constant: -18),
                pill.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
                pill.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: -84),
                pill.widthAnchor.constraint(lessThanOrEqualTo: self.view.widthAnchor, multiplier: 0.82)
            ])
            self.toastView = pill

            UIView.animate(withDuration: 0.22) {
                pill.alpha = 1
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.3) { [weak pill] in
                guard let pill = pill else { return }
                UIView.animate(withDuration: 0.25, animations: {
                    pill.alpha = 0
                }, completion: { _ in
                    pill.removeFromSuperview()
                })
            }
        }
    }

    func hostTryGoOnline() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if !self.downloadEngine.isOnline() {
                self.hostShowToast("Still offline - check Wi-Fi or Cellular")
                return
            }
            self.resolveBootstrapAndLoad()
        }
    }
}
