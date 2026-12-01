import Foundation

public protocol NetMirrorHostDelegate: AnyObject {
    func hostExitApp()
    func hostDownloadUpdate(url: String)
    func hostShareText(_ text: String)
    func hostIsSystemDarkMode() -> Bool
    func hostEnterVideoPlayer()
    func hostExitVideoPlayer()
    func hostToggleVideoOrientation() -> Bool
    func hostGetCurrentRefreshRate() -> Int
    func hostGetSupportedRefreshRatesJson() -> String
    func hostSetRefreshRate(_ hz: Int) -> Bool
    func hostShowToast(_ message: String)
    func hostTryGoOnline()
}

public final class NetMirrorBridge {
    private let downloadEngine: DownloadEngine
    private let server: LocalMediaServer
    private let defaults: UserDefaults
    private weak var host: NetMirrorHostDelegate?

    private let uiPrefsKey = "nm_ui_prefs"
    private var lastGithubCacheJson: String = ""
    private var lastGithubFetchTs: TimeInterval = 0
    private let releaseAtomUrl = URL(string: "https://github.com/smartworldarafath/Netmirror/releases.atom")!

    public init(
        downloadEngine: DownloadEngine,
        server: LocalMediaServer,
        host: NetMirrorHostDelegate? = nil,
        defaults: UserDefaults = .standard
    ) {
        self.downloadEngine = downloadEngine
        self.server = server
        self.host = host
        self.defaults = defaults
    }

    public func setHostDelegate(_ host: NetMirrorHostDelegate) {
        self.host = host
    }

    public static let promptPrefix = "__NM_BRIDGE__:"

    public static func encodePromptResponse(_ value: Any?) -> String {
        let obj: [String: Any] = ["v": value ?? NSNull()]
        guard let data = try? JSONSerialization.data(withJSONObject: obj, options: []),
              let json = String(data: data, encoding: .utf8) else {
            return "{}"
        }
        return json
    }

    public func handlePromptPayload(_ prompt: String) -> String? {
        guard prompt.hasPrefix(Self.promptPrefix) else { return nil }
        let jsonPart = String(prompt.dropFirst(Self.promptPrefix.count))
        guard let data = jsonPart.data(using: .utf8),
              let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let method = obj["method"] as? String else {
            return Self.encodePromptResponse(nil)
        }
        let args = obj["args"] as? [Any] ?? []
        let result = dispatch(method: method, args: args)
        return Self.encodePromptResponse(result)
    }

    /// Dispatches synchronous JS bridge calls encoded via `window.prompt("__NM_BRIDGE__:" + json)`.
    public func dispatch(method: String, args: [Any]) -> Any? {
        let strArg: (Int) -> String = { idx in
            guard idx < args.count else { return "" }
            if let s = args[idx] as? String { return s }
            if let n = args[idx] as? NSNumber { return n.stringValue }
            return ""
        }
        let intArg: (Int) -> Int = { idx in
            guard idx < args.count else { return 0 }
            if let n = args[idx] as? NSNumber { return n.intValue }
            if let s = args[idx] as? String, let v = Int(s) { return v }
            return 0
        }

        switch method {
        case "downloadUpdate":
            host?.hostDownloadUpdate(url: strArg(0))
            return nil
        case "exitApp":
            host?.hostExitApp()
            return nil
        case "getAppVersion":
            return Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "3.6.5"
        case "getApkSizeMb":
            return computeBundleSizeMb()
        case "shareText":
            host?.hostShareText(strArg(0))
            return nil
        case "isSystemDarkMode":
            return host?.hostIsSystemDarkMode() ?? true
        case "enterVideoPlayer":
            host?.hostEnterVideoPlayer()
            return nil
        case "exitVideoPlayer":
            host?.hostExitVideoPlayer()
            return nil
        case "toggleVideoOrientation":
            return host?.hostToggleVideoOrientation() ?? false
        case "getCurrentRefreshRate":
            return host?.hostGetCurrentRefreshRate() ?? 60
        case "getSupportedRefreshRates":
            return host?.hostGetSupportedRefreshRatesJson() ?? "[60]"
        case "setRefreshRate":
            return host?.hostSetRefreshRate(intArg(0)) ?? false
        case "showToast":
            host?.hostShowToast(strArg(0))
            return nil
        case "startMediaDownload":
            return downloadEngine.startDownload(specJson: strArg(0))
        case "pauseMediaDownload":
            downloadEngine.pauseDownload(id: strArg(0))
            return nil
        case "resumeMediaDownload":
            downloadEngine.resumeDownload(id: strArg(0))
            return nil
        case "deleteMediaDownloads":
            downloadEngine.deleteDownloads(jsonIds: strArg(0))
            return nil
        case "getMediaDownloads":
            return downloadEngine.getDownloadsJson()
        case "getLocalServerUrl":
            return server.baseUrl
        case "getDownloadedSubtitleVtt":
            return downloadEngine.getSubtitleVtt(id: strArg(0))
        case "saveUiPrefs":
            let val = strArg(0)
            if !val.isEmpty { defaults.set(val, forKey: uiPrefsKey) }
            return nil
        case "getUiPrefs":
            return defaults.string(forKey: uiPrefsKey) ?? ""
        case "tryGoOnline":
            host?.hostTryGoOnline()
            return nil
        case "getDownloadNetworkPrefs":
            return downloadEngine.getDownloadNetworkPrefsJson()
        case "setDownloadNetworkPrefs":
            return downloadEngine.setDownloadNetworkPrefsJson(strArg(0))
        case "checkGithubReleases":
            return checkGithubReleases()
        default:
            return nil
        }
    }

    public func computeBundleSizeMb() -> String {
        let bundleUrl = Bundle.main.bundleURL
        let fm = FileManager.default
        guard let enumerator = fm.enumerator(at: bundleUrl, includingPropertiesForKeys: [.fileSizeKey], options: []) else {
            return "12.4 MB"
        }
        var total: Int64 = 0
        for case let fileUrl as URL in enumerator {
            if let values = try? fileUrl.resourceValues(forKeys: [.fileSizeKey]),
               let size = values.fileSize {
                total += Int64(size)
            }
        }
        let mb = Double(max(total, 1_000_000)) / (1024.0 * 1024.0)
        return String(format: "%.1f MB", mb)
    }

    public func checkGithubReleases() -> String {
        let now = Date().timeIntervalSince1970
        if !lastGithubCacheJson.isEmpty && (now - lastGithubFetchTs) < 120 {
            return lastGithubCacheJson
        }

        let sem = DispatchSemaphore(value: 0)
        var fetchedXml: String?
        var req = URLRequest(url: releaseAtomUrl)
        req.timeoutInterval = 10
        req.setValue("NetMirror-iOS/3.6.5", forHTTPHeaderField: "User-Agent")

        URLSession.shared.dataTask(with: req) { data, response, _ in
            defer { sem.signal() }
            guard let http = response as? HTTPURLResponse, http.statusCode < 400,
                  let data = data, let text = String(data: data, encoding: .utf8) else {
                return
            }
            fetchedXml = text
        }.resume()
        _ = sem.wait(timeout: .now() + 10.5)

        if let xml = fetchedXml,
           let json = GithubReleaseParser.parseAtomFeedToReleaseJson(xml: xml, preferredAssetExtension: ".ipa") {
            lastGithubCacheJson = json
            lastGithubFetchTs = now
            return json
        }
        return lastGithubCacheJson.isEmpty ? "{\"ok\":false,\"error\":\"unreachable\"}" : lastGithubCacheJson
    }

    public static func generateDocumentStartShimScript(isDarkMode: Bool) -> String {
        let initialDark = isDarkMode ? "true" : "false"
        return """
        (function(){
          if (window.__NM_IOS_SHIM__) return;
          window.__NM_IOS_SHIM__ = true;
          window.__NM_IOS__ = true;
          window.__NM_IOS_DARK__ = \(initialDark);
          if (!window.ReactNativeWebView) {
            window.ReactNativeWebView = { postMessage: function(){} };
          }
          try { if (document && document.documentElement) document.documentElement.classList.add('nm-ios'); } catch(e) {}
          function invokeSync(method, args) {
            try {
              var payload = "__NM_BRIDGE__:" + JSON.stringify({ method: method, args: Array.prototype.slice.call(args || []) });
              var raw = window.prompt(payload, "");
              if (raw === null || raw === undefined || raw === "") return "";
              var parsed = JSON.parse(raw);
              return parsed ? parsed.v : undefined;
            } catch (e) {
              return undefined;
            }
          }
          var methods = [
            "downloadUpdate","exitApp","getAppVersion","getApkSizeMb","shareText",
            "isSystemDarkMode","enterVideoPlayer","exitVideoPlayer","toggleVideoOrientation",
            "getCurrentRefreshRate","getSupportedRefreshRates","setRefreshRate","showToast",
            "startMediaDownload","pauseMediaDownload","resumeMediaDownload","deleteMediaDownloads",
            "getMediaDownloads","getLocalServerUrl","getDownloadedSubtitleVtt",
            "saveUiPrefs","getUiPrefs","tryGoOnline","getDownloadNetworkPrefs",
            "setDownloadNetworkPrefs","checkGithubReleases"
          ];
          var bridge = {};
          for (var i = 0; i < methods.length; i++) {
            (function(name){
              bridge[name] = function() {
                return invokeSync(name, arguments);
              };
            })(methods[i]);
          }
          window.NetMirrorNative = bridge;
        })();
        """
    }
}
