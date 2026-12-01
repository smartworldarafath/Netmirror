import Foundation
import Network

public final class DownloadEngine {
    public let rootDir: URL
    private let defaults: UserDefaults
    private weak var server: LocalMediaServer?

    private let lock = NSLock()
    private let workQueue = DispatchQueue(label: "app.netmirror.downloadengine", qos: .utility, attributes: .concurrent)
    private var itemsById: [String: DownloadItemMeta] = [:]
    private var orderIds: [String] = []
    private var activeTokens: [String: JobControl] = [:]

    private let pathMonitor = NWPathMonitor()
    private let monitorQueue = DispatchQueue(label: "app.netmirror.netmonitor")
    private var currentIsOnline = true
    private var currentIsWifi = true
    private var currentIsCellular = false

    private let networkPrefsKey = "nm_dl_network_prefs"
    private let urlSession: URLSession

    public final class JobControl {
        private let lock = NSLock()
        private var _paused = false
        private var _canceled = false
        private var tasks: [URLSessionTask] = []

        public var isPaused: Bool {
            lock.lock(); defer { lock.unlock() }
            return _paused
        }

        public var isCanceled: Bool {
            lock.lock(); defer { lock.unlock() }
            return _canceled
        }

        public func pause() {
            lock.lock()
            _paused = true
            let copy = tasks
            lock.unlock()
            copy.forEach { $0.cancel() }
        }

        public func cancel() {
            lock.lock()
            _canceled = true
            let copy = tasks
            lock.unlock()
            copy.forEach { $0.cancel() }
        }

        public func track(_ task: URLSessionTask) {
            lock.lock()
            if !_paused && !_canceled {
                tasks.append(task)
            } else {
                task.cancel()
            }
            lock.unlock()
        }

        public func untrack(_ task: URLSessionTask) {
            lock.lock()
            tasks.removeAll { $0 === task }
            lock.unlock()
        }
    }

    public init(rootDir: URL, server: LocalMediaServer?, defaults: UserDefaults = .standard, session: URLSession? = nil) {
        self.rootDir = rootDir
        self.server = server
        self.defaults = defaults
        if let session = session {
            self.urlSession = session
        } else {
            let cfg = URLSessionConfiguration.default
            cfg.timeoutIntervalForRequest = 25
            cfg.timeoutIntervalForResource = 600
            cfg.httpMaximumConnectionsPerHost = 6
            self.urlSession = URLSession(configuration: cfg)
        }
        try? FileManager.default.createDirectory(at: rootDir, withIntermediateDirectories: true)
        loadAllExistingJobs()
        startNetworkMonitor()
    }

    deinit {
        pathMonitor.cancel()
    }

    private func startNetworkMonitor() {
        pathMonitor.pathUpdateHandler = { [weak self] path in
            guard let self = self else { return }
            let online = (path.status == .satisfied)
            let wifi = path.usesInterfaceType(.wifi) || path.usesInterfaceType(.wiredEthernet)
            let cellular = path.usesInterfaceType(.cellular) && !wifi

            self.lock.lock()
            self.currentIsOnline = online
            self.currentIsWifi = wifi
            self.currentIsCellular = cellular
            self.lock.unlock()

            self.enforceNetworkPolicyAll()
        }
        pathMonitor.start(queue: monitorQueue)
    }

    public func isOnline() -> Bool {
        lock.lock(); defer { lock.unlock() }
        return currentIsOnline
    }

    public func updateNetworkStateForTesting(online: Bool, isWifi: Bool, isCellular: Bool) {
        lock.lock()
        currentIsOnline = online
        currentIsWifi = isWifi
        currentIsCellular = isCellular
        lock.unlock()
        enforceNetworkPolicyAll()
    }

    public func getDownloadNetworkPrefs() -> DownloadNetworkPrefs {
        guard let raw = defaults.string(forKey: networkPrefsKey),
              let data = raw.data(using: .utf8),
              let prefs = try? JSONDecoder().decode(DownloadNetworkPrefs.self, from: data) else {
            return DownloadNetworkPrefs(allowWifi: true, allowCellular: true)
        }
        return prefs
    }

    public func setDownloadNetworkPrefsJson(_ jsonStr: String) -> String {
        if let data = jsonStr.data(using: .utf8),
           let decoded = try? JSONDecoder().decode(DownloadNetworkPrefs.self, from: data) {
            if let outData = try? JSONEncoder().encode(decoded),
               let outStr = String(data: outData, encoding: .utf8) {
                defaults.set(outStr, forKey: networkPrefsKey)
            }
            enforceNetworkPolicyAll()
        }
        let current = getDownloadNetworkPrefs()
        let data = (try? JSONEncoder().encode(current)) ?? Data("{\"allowWifi\":true,\"allowCellular\":true}".utf8)
        return String(data: data, encoding: .utf8) ?? "{\"allowWifi\":true,\"allowCellular\":true}"
    }

    public func getDownloadNetworkPrefsJson() -> String {
        let current = getDownloadNetworkPrefs()
        let data = (try? JSONEncoder().encode(current)) ?? Data("{\"allowWifi\":true,\"allowCellular\":true}".utf8)
        return String(data: data, encoding: .utf8) ?? "{\"allowWifi\":true,\"allowCellular\":true}"
    }

    public func getDownloadsJson() -> String {
        lock.lock()
        let snapshot = orderIds.compactMap { itemsById[$0] }
        lock.unlock()

        let env = DownloadsEnvelope(serverUrl: server?.baseUrl ?? "", items: snapshot)
        guard let data = try? JSONEncoder().encode(env),
              let json = String(data: data, encoding: .utf8) else {
            return "{\"serverUrl\":\"\",\"items\":[]}"
        }
        return json
    }

    public func getSubtitleVtt(id rawId: String) -> String {
        let safeId = PathSanitizer.sanitizeIdentifier(rawId)
        guard !safeId.isEmpty else { return "" }
        let file = rootDir.appendingPathComponent(safeId, isDirectory: true).appendingPathComponent("sub.vtt")
        return (try? String(contentsOf: file, encoding: .utf8)) ?? ""
    }

    public func startDownload(specJson: String) -> String {
        guard let data = specJson.data(using: .utf8),
              let spec = try? JSONDecoder().decode(DownloadSpec.self, from: data) else {
            return "ERR:invalid_json"
        }

        let safeId = PathSanitizer.sanitizeIdentifier(spec.id)
        guard !safeId.isEmpty else { return "ERR:missing_id" }

        let jobDir = rootDir.appendingPathComponent(safeId, isDirectory: true)
        try? FileManager.default.createDirectory(at: jobDir, withIntermediateDirectories: true)

        let jobFile = jobDir.appendingPathComponent("job.json")
        try? data.write(to: jobFile, options: .atomic)

        var hasSub = false
        if let vtt = spec.vttText?.trimmingCharacters(in: .whitespacesAndNewlines), !vtt.isEmpty {
            let subFile = jobDir.appendingPathComponent("sub.vtt")
            try? Data(vtt.utf8).write(to: subFile, options: .atomic)
            hasSub = true
        }

        let videoSegs = spec.videoSegUrls ?? []
        let audioSegs = spec.audioSegUrls ?? []
        let totalSegs = (spec.isMp4 == true) ? 1 : (videoSegs.count + audioSegs.count)

        lock.lock()
        let existingCreated = itemsById[safeId]?.createdAtMs
        let prefs = getDownloadNetworkPrefs()
        let online = currentIsOnline
        let wifi = currentIsWifi
        let cellular = currentIsCellular
        let allowedNow = online && prefs.allows(isWifi: wifi, isCellular: cellular)

        let waitMessage: String = {
            if !online { return "Waiting for internet connection" }
            if !prefs.allowWifi && !prefs.allowCellular { return "Downloads disabled by network settings" }
            if cellular && !prefs.allowCellular { return "Waiting for Wi-Fi (cellular paused)" }
            if wifi && !prefs.allowWifi { return "Waiting for Mobile Data (Wi-Fi paused)" }
            return "Waiting for allowed network"
        }()

        let meta = DownloadItemMeta(
            id: safeId,
            postId: spec.postId ?? "",
            epId: spec.epId ?? "",
            type: spec.type ?? "movie",
            title: spec.title ?? "Untitled",
            seriesTitle: spec.seriesTitle ?? "",
            season: spec.season ?? "",
            epNum: spec.epNum ?? "",
            epTitle: spec.epTitle ?? "",
            year: spec.year ?? "",
            runtime: spec.runtime ?? "",
            match: spec.match ?? "",
            ua: spec.ua ?? "",
            desc: spec.desc ?? "",
            cast: spec.cast ?? "",
            poster: spec.poster ?? "",
            vPoster: spec.vPoster ?? "",
            ott: spec.ott ?? "",
            qualityLabel: spec.qualityLabel ?? "HD",
            audioLabel: spec.audioLabel ?? "Original Audio",
            audioLang: spec.audioLang ?? "und",
            subLabel: spec.subLabel ?? "Subtitles",
            isMp4: spec.isMp4 ?? false,
            status: allowedNow ? "downloading" : "paused",
            waitingNetwork: !allowedNow,
            errorMsg: allowedNow ? "" : waitMessage,
            estTotalBytes: max(0, spec.estBytes ?? 0),
            downloadedBytes: itemsById[safeId]?.downloadedBytes ?? 0,
            totalSegs: max(1, totalSegs),
            completedSegs: itemsById[safeId]?.completedSegs ?? 0,
            speedBps: 0,
            hasSubtitle: hasSub,
            createdAtMs: existingCreated ?? Int64(Date().timeIntervalSince1970 * 1000)
        )

        itemsById[safeId] = meta
        if !orderIds.contains(safeId) {
            orderIds.insert(safeId, at: 0)
        }
        persistMetaUnlocked(meta)
        lock.unlock()

        if allowedNow {
            launchJobWorker(id: safeId, spec: spec)
            return "OK:\(safeId)"
        }
        return "WAIT:\(waitMessage)"
    }

    public func pauseDownload(id rawId: String) {
        let safeId = PathSanitizer.sanitizeIdentifier(rawId)
        guard !safeId.isEmpty else { return }

        lock.lock()
        let token = activeTokens[safeId]
        if var meta = itemsById[safeId], meta.status != "completed" {
            meta.status = "paused"
            meta.waitingNetwork = false
            meta.errorMsg = ""
            meta.speedBps = 0
            itemsById[safeId] = meta
            persistMetaUnlocked(meta)
        }
        lock.unlock()
        token?.pause()
    }

    public func resumeDownload(id rawId: String) {
        let safeId = PathSanitizer.sanitizeIdentifier(rawId)
        guard !safeId.isEmpty else { return }

        let jobFile = rootDir.appendingPathComponent(safeId, isDirectory: true).appendingPathComponent("job.json")
        guard let data = try? Data(contentsOf: jobFile),
              let spec = try? JSONDecoder().decode(DownloadSpec.self, from: data) else {
            return
        }

        lock.lock()
        guard var meta = itemsById[safeId], meta.status != "completed" else {
            lock.unlock()
            return
        }
        let prefs = getDownloadNetworkPrefs()
        let allowedNow = currentIsOnline && prefs.allows(isWifi: currentIsWifi, isCellular: currentIsCellular)
        if !allowedNow {
            meta.status = "paused"
            meta.waitingNetwork = true
            meta.speedBps = 0
            meta.errorMsg = !currentIsOnline ? "Waiting for internet connection"
                : (currentIsCellular && !prefs.allowCellular ? "Waiting for Wi-Fi (cellular paused)" : "Waiting for allowed network")
            itemsById[safeId] = meta
            persistMetaUnlocked(meta)
            lock.unlock()
            return
        }
        meta.status = "downloading"
        meta.waitingNetwork = false
        meta.errorMsg = ""
        itemsById[safeId] = meta
        persistMetaUnlocked(meta)
        lock.unlock()

        launchJobWorker(id: safeId, spec: spec)
    }

    public func deleteDownloads(jsonIds: String) {
        guard let data = jsonIds.data(using: .utf8),
              let ids = try? JSONSerialization.jsonObject(with: data) as? [String] else {
            return
        }

        for raw in ids {
            let safeId = PathSanitizer.sanitizeIdentifier(raw)
            guard !safeId.isEmpty else { continue }

            lock.lock()
            let token = activeTokens.removeValue(forKey: safeId)
            itemsById.removeValue(forKey: safeId)
            orderIds.removeAll { $0 == safeId }
            lock.unlock()

            token?.cancel()
            let dir = rootDir.appendingPathComponent(safeId, isDirectory: true)
            try? FileManager.default.removeItem(at: dir)
        }
    }

    public func enforceNetworkPolicyAll() {
        let prefs = getDownloadNetworkPrefs()
        lock.lock()
        let online = currentIsOnline
        let wifi = currentIsWifi
        let cellular = currentIsCellular
        let allowedNow = online && prefs.allows(isWifi: wifi, isCellular: cellular)
        let idsSnapshot = orderIds
        var toPause: [(String, JobControl?)] = []
        var toResume: [String] = []

        for id in idsSnapshot {
            guard var meta = itemsById[id], meta.status != "completed" else { continue }
            if !allowedNow && meta.status == "downloading" {
                meta.status = "paused"
                meta.waitingNetwork = true
                meta.speedBps = 0
                meta.errorMsg = !online ? "Waiting for internet connection"
                    : (cellular && !prefs.allowCellular ? "Waiting for Wi-Fi (cellular paused)" : "Waiting for Mobile Data (Wi-Fi paused)")
                itemsById[id] = meta
                persistMetaUnlocked(meta)
                toPause.append((id, activeTokens[id]))
            } else if allowedNow && meta.status == "paused" && meta.waitingNetwork {
                toResume.append(id)
            }
        }
        lock.unlock()

        for (_, token) in toPause {
            token?.pause()
        }
        for id in toResume {
            resumeDownload(id: id)
        }
    }

    // MARK: - Persistence & Recovery

    private func loadAllExistingJobs() {
        guard let dirs = try? FileManager.default.contentsOfDirectory(
            at: rootDir,
            includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]
        ) else { return }

        var loaded: [DownloadItemMeta] = []
        for dir in dirs {
            let metaUrl = dir.appendingPathComponent("meta.json")
            guard let data = try? Data(contentsOf: metaUrl),
                  var meta = try? JSONDecoder().decode(DownloadItemMeta.self, from: data) else {
                continue
            }
            if meta.status == "downloading" {
                meta.status = "paused"
                meta.speedBps = 0
                if let fixed = try? JSONEncoder().encode(meta) {
                    try? fixed.write(to: metaUrl, options: .atomic)
                }
            }
            loaded.append(meta)
        }
        loaded.sort { $0.createdAtMs > $1.createdAtMs }

        lock.lock()
        for item in loaded {
            itemsById[item.id] = item
            orderIds.append(item.id)
        }
        lock.unlock()
    }

    private func persistMetaUnlocked(_ meta: DownloadItemMeta) {
        let dir = rootDir.appendingPathComponent(meta.id, isDirectory: true)
        let url = dir.appendingPathComponent("meta.json")
        if let data = try? JSONEncoder().encode(meta) {
            try? data.write(to: url, options: .atomic)
        }
    }

    // MARK: - Background Worker

    private func launchJobWorker(id: String, spec: DownloadSpec) {
        lock.lock()
        if activeTokens[id] != nil {
            lock.unlock()
            return
        }
        let token = JobControl()
        activeTokens[id] = token
        lock.unlock()

        workQueue.async { [weak self] in
            guard let self = self else { return }
            defer {
                self.lock.lock()
                self.activeTokens.removeValue(forKey: id)
                self.lock.unlock()
            }
            self.runJob(id: id, spec: spec, token: token)
        }
    }

    private func runJob(id: String, spec: DownloadSpec, token: JobControl) {
        let jobDir = rootDir.appendingPathComponent(id, isDirectory: true)

        if spec.isMp4 == true, let mp4Str = spec.mp4Url, let mp4Url = URL(string: mp4Str) {
            runMp4Job(id: id, jobDir: jobDir, mp4Url: mp4Url, spec: spec, token: token)
            return
        }

        let videoSegs = spec.videoSegUrls ?? []
        let audioSegs = spec.audioSegUrls ?? []
        guard !videoSegs.isEmpty else {
            markError(id: id, message: "No playable segments found")
            return
        }

        // Download optional AES keys
        var vKeyFile: String?
        if let vKeyStr = spec.videoKeyUrl, !vKeyStr.isEmpty, let vKeyUrl = URL(string: vKeyStr) {
            let keyDest = jobDir.appendingPathComponent("v_key.bin")
            if !FileManager.default.fileExists(atPath: keyDest.path) {
                if !downloadSimpleFileSync(url: vKeyUrl, dest: keyDest, spec: spec, token: token) {
                    if !token.isPaused && !token.isCanceled {
                        markError(id: id, message: "Failed to fetch decryption key")
                    }
                    return
                }
            }
            vKeyFile = "v_key.bin"
        }

        var aKeyFile: String?
        if let aKeyStr = spec.audioKeyUrl, !aKeyStr.isEmpty, let aKeyUrl = URL(string: aKeyStr) {
            let keyDest = jobDir.appendingPathComponent("a_key.bin")
            if !FileManager.default.fileExists(atPath: keyDest.path) {
                if !downloadSimpleFileSync(url: aKeyUrl, dest: keyDest, spec: spec, token: token) {
                    if !token.isPaused && !token.isCanceled {
                        markError(id: id, message: "Failed to fetch audio key")
                    }
                    return
                }
            }
            aKeyFile = "a_key.bin"
        }

        struct SegWork {
            let urlStr: String
            let fileName: String
        }
        var tasks: [SegWork] = []
        tasks.reserveCapacity(videoSegs.count + audioSegs.count)
        for (idx, u) in videoSegs.enumerated() {
            tasks.append(SegWork(urlStr: u, fileName: String(format: "v_%05d.ts", idx)))
        }
        for (idx, u) in audioSegs.enumerated() {
            tasks.append(SegWork(urlStr: u, fileName: String(format: "a_%05d.ts", idx)))
        }

        let progressLock = NSLock()
        var completedCount = 0
        var totalBytes: Int64 = 0
        var lastSpeedTick = Date().timeIntervalSince1970
        var bytesSinceTick: Int64 = 0
        var firstError: String?

        // Count already-downloaded segments on resume
        var pending: [SegWork] = []
        for t in tasks {
            let dest = jobDir.appendingPathComponent(t.fileName)
            if let attrs = try? FileManager.default.attributesOfItem(atPath: dest.path),
               let sz = (attrs[.size] as? NSNumber)?.int64Value, sz > 0 {
                completedCount += 1
                totalBytes += sz
            } else {
                pending.append(t)
            }
        }
        updateProgress(id: id, downloadedBytes: totalBytes, completedSegs: completedCount, speedBps: 0)

        let group = DispatchGroup()
        let concurrencySem = DispatchSemaphore(value: 4)

        for seg in pending {
            if token.isPaused || token.isCanceled { break }
            concurrencySem.wait()
            if token.isPaused || token.isCanceled {
                concurrencySem.signal()
                break
            }

            group.enter()
            workQueue.async {
                defer {
                    concurrencySem.signal()
                    group.leave()
                }
                guard let url = URL(string: seg.urlStr) else {
                    progressLock.lock()
                    if firstError == nil { firstError = "Invalid segment URL" }
                    progressLock.unlock()
                    return
                }
                let dest = jobDir.appendingPathComponent(seg.fileName)
                let size = self.downloadSegmentWithRetrySync(url: url, dest: dest, spec: spec, token: token, retries: 2)
                if size <= 0 {
                    progressLock.lock()
                    if firstError == nil && !token.isPaused && !token.isCanceled {
                        firstError = "Segment download interrupted"
                    }
                    progressLock.unlock()
                    return
                }

                progressLock.lock()
                completedCount += 1
                totalBytes += size
                bytesSinceTick += size
                let now = Date().timeIntervalSince1970
                let dt = now - lastSpeedTick
                var speed: Int64?
                if dt >= 0.65 || completedCount == tasks.count {
                    speed = Int64(Double(bytesSinceTick) / max(0.25, dt))
                    lastSpeedTick = now
                    bytesSinceTick = 0
                }
                let curDone = completedCount
                let curBytes = totalBytes
                progressLock.unlock()

                if let spd = speed {
                    self.updateProgress(id: id, downloadedBytes: curBytes, completedSegs: curDone, speedBps: spd)
                }
            }
        }

        group.wait()

        if token.isPaused || token.isCanceled { return }
        if let err = firstError {
            markError(id: id, message: err)
            return
        }

        // Write playlists (with fMP4 init check on first segment)
        let firstVideoHeader = readPrefixBytes(jobDir.appendingPathComponent("v_00000.ts"), count: 12)
        let videoM3u8 = HLSManifestBuilder.buildMediaPlaylist(
            prefix: "v_",
            segmentCount: videoSegs.count,
            durations: spec.videoDurations ?? [],
            keyFileName: vKeyFile,
            keyMethod: spec.videoKeyMethod,
            keyIv: spec.videoKeyIv,
            firstSegmentIsFmp4Init: HLSManifestBuilder.isFmp4InitData(firstVideoHeader)
        )
        try? Data(videoM3u8.utf8).write(to: jobDir.appendingPathComponent("video.m3u8"), options: .atomic)

        if !audioSegs.isEmpty {
            let firstAudioHeader = readPrefixBytes(jobDir.appendingPathComponent("a_00000.ts"), count: 12)
            let audioM3u8 = HLSManifestBuilder.buildMediaPlaylist(
                prefix: "a_",
                segmentCount: audioSegs.count,
                durations: spec.audioDurations ?? [],
                keyFileName: aKeyFile,
                keyMethod: spec.audioKeyMethod,
                keyIv: spec.audioKeyIv,
                firstSegmentIsFmp4Init: HLSManifestBuilder.isFmp4InitData(firstAudioHeader)
            )
            try? Data(audioM3u8.utf8).write(to: jobDir.appendingPathComponent("audio.m3u8"), options: .atomic)
        }

        let masterM3u8 = HLSManifestBuilder.buildMasterPlaylist(
            hasAudioTrack: !audioSegs.isEmpty,
            audioLang: spec.audioLang ?? "und",
            audioLabel: spec.audioLabel ?? "Audio"
        )
        try? Data(masterM3u8.utf8).write(to: jobDir.appendingPathComponent("master.m3u8"), options: .atomic)

        markCompleted(id: id, downloadedBytes: totalBytes, totalSegs: tasks.count)
    }

    private func runMp4Job(id: String, jobDir: URL, mp4Url: URL, spec: DownloadSpec, token: JobControl) {
        let dest = jobDir.appendingPathComponent("media.mp4")
        var req = buildRequest(url: mp4Url, spec: spec)
        req.timeoutInterval = 60

        let sem = DispatchSemaphore(value: 0)
        var downloadedSize: Int64 = 0
        var errorMsg: String?

        let task = urlSession.downloadTask(with: req) { tmpUrl, response, err in
            defer { sem.signal() }
            if token.isPaused || token.isCanceled { return }
            if let err = err {
                errorMsg = err.localizedDescription
                return
            }
            if let http = response as? HTTPURLResponse, http.statusCode >= 400 {
                errorMsg = "HTTP \(http.statusCode)"
                return
            }
            guard let tmpUrl = tmpUrl else {
                errorMsg = "Empty download"
                return
            }
            do {
                if FileManager.default.fileExists(atPath: dest.path) {
                    try FileManager.default.removeItem(at: dest)
                }
                try FileManager.default.moveItem(at: tmpUrl, to: dest)
                let attrs = try FileManager.default.attributesOfItem(atPath: dest.path)
                downloadedSize = (attrs[.size] as? NSNumber)?.int64Value ?? 0
            } catch {
                errorMsg = error.localizedDescription
            }
        }
        token.track(task)
        let obs = task.progress.observe(\.completedUnitCount) { [weak self] prog, _ in
            if !token.isPaused && !token.isCanceled {
                self?.updateProgress(id: id, downloadedBytes: prog.completedUnitCount, completedSegs: 0, speedBps: 0)
            }
        }
        task.resume()
        sem.wait()
        obs.invalidate()
        token.untrack(task)

        if token.isPaused || token.isCanceled { return }
        if let err = errorMsg {
            markError(id: id, message: err)
            return
        }
        markCompleted(id: id, downloadedBytes: downloadedSize, totalSegs: 1)
    }

    private func buildRequest(url: URL, spec: DownloadSpec) -> URLRequest {
        var req = URLRequest(url: url)
        if let ua = spec.uaHeader, !ua.isEmpty { req.setValue(ua, forHTTPHeaderField: "User-Agent") }
        if let ref = spec.referer, !ref.isEmpty { req.setValue(ref, forHTTPHeaderField: "Referer") }
        if let ck = spec.cookies, !ck.isEmpty { req.setValue(ck, forHTTPHeaderField: "Cookie") }
        return req
    }

    private func downloadSimpleFileSync(url: URL, dest: URL, spec: DownloadSpec, token: JobControl) -> Bool {
        return downloadSegmentWithRetrySync(url: url, dest: dest, spec: spec, token: token, retries: 1) > 0
    }

    private func downloadSegmentWithRetrySync(url: URL, dest: URL, spec: DownloadSpec, token: JobControl, retries: Int) -> Int64 {
        for attempt in 0...retries {
            if token.isPaused || token.isCanceled { return -1 }
            let req = buildRequest(url: url, spec: spec)
            let sem = DispatchSemaphore(value: 0)
            var resultSize: Int64 = -1

            let task = urlSession.dataTask(with: req) { data, response, err in
                defer { sem.signal() }
                if token.isPaused || token.isCanceled { return }
                if err != nil { return }
                if let http = response as? HTTPURLResponse, http.statusCode >= 400 { return }
                guard let data = data, !data.isEmpty else { return }
                do {
                    try data.write(to: dest, options: .atomic)
                    resultSize = Int64(data.count)
                } catch {
                    resultSize = -1
                }
            }
            token.track(task)
            task.resume()
            sem.wait()
            token.untrack(task)

            if resultSize > 0 { return resultSize }
            if attempt < retries && !token.isPaused && !token.isCanceled {
                Thread.sleep(forTimeInterval: 0.35)
            }
        }
        return -1
    }

    private func readPrefixBytes(_ url: URL, count: Int) -> Data {
        guard let handle = try? FileHandle(forReadingFrom: url) else { return Data() }
        defer { try? handle.close() }
        return (try? handle.read(upToCount: count)) ?? Data()
    }

    private func updateProgress(id: String, downloadedBytes: Int64, completedSegs: Int, speedBps: Int64) {
        lock.lock()
        guard var meta = itemsById[id], meta.status == "downloading" else {
            lock.unlock()
            return
        }
        meta.downloadedBytes = downloadedBytes
        meta.completedSegs = completedSegs
        meta.speedBps = speedBps
        if downloadedBytes > meta.estTotalBytes {
            meta.estTotalBytes = downloadedBytes
        }
        itemsById[id] = meta
        persistMetaUnlocked(meta)
        lock.unlock()
    }

    private func markCompleted(id: String, downloadedBytes: Int64, totalSegs: Int) {
        lock.lock()
        guard var meta = itemsById[id] else {
            lock.unlock()
            return
        }
        meta.status = "completed"
        meta.waitingNetwork = false
        meta.errorMsg = ""
        meta.speedBps = 0
        meta.downloadedBytes = downloadedBytes
        meta.estTotalBytes = downloadedBytes
        meta.totalSegs = max(1, totalSegs)
        meta.completedSegs = max(1, totalSegs)
        itemsById[id] = meta
        persistMetaUnlocked(meta)
        lock.unlock()
    }

    private func markError(id: String, message: String) {
        lock.lock()
        guard var meta = itemsById[id], meta.status != "paused" else {
            lock.unlock()
            return
        }
        meta.status = "error"
        meta.waitingNetwork = false
        meta.speedBps = 0
        meta.errorMsg = message
        itemsById[id] = meta
        persistMetaUnlocked(meta)
        lock.unlock()
    }
}
