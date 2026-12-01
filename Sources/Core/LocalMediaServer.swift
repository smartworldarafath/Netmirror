import Foundation
import Network

public final class LocalMediaServer {
    public let downloadsRootDir: URL
    public let webAssetsDir: URL?

    private let queue = DispatchQueue(label: "app.netmirror.localserver", qos: .userInitiated, attributes: .concurrent)
    private let stateLock = NSLock()
    private var listener: NWListener?
    private var boundPort: UInt16 = 0
    private var isRunning = false

    public init(downloadsRootDir: URL, webAssetsDir: URL? = nil) {
        self.downloadsRootDir = downloadsRootDir
        self.webAssetsDir = webAssetsDir
    }

    public var baseUrl: String {
        stateLock.lock()
        let port = boundPort
        stateLock.unlock()
        return port > 0 ? "http://127.0.0.1:\(port)" : ""
    }

    public func start() throws {
        stateLock.lock()
        if isRunning, boundPort > 0 {
            stateLock.unlock()
            return
        }
        stateLock.unlock()

        let params = NWParameters.tcp
        params.requiredLocalEndpoint = NWEndpoint.hostPort(host: .ipv4(.loopback), port: .any)
        params.allowLocalEndpointReuse = true

        let newListener = try NWListener(using: params)
        let readySem = DispatchSemaphore(value: 0)
        var startError: Error?

        newListener.stateUpdateHandler = { [weak self] state in
            guard let self = self else { return }
            switch state {
            case .ready:
                self.stateLock.lock()
                if let port = newListener.port?.rawValue {
                    self.boundPort = port
                    self.isRunning = true
                }
                self.stateLock.unlock()
                readySem.signal()
            case .failed(let err):
                startError = err
                self.stateLock.lock()
                self.isRunning = false
                self.stateLock.unlock()
                readySem.signal()
            case .cancelled:
                self.stateLock.lock()
                self.isRunning = false
                self.stateLock.unlock()
            default:
                break
            }
        }

        newListener.newConnectionHandler = { [weak self] connection in
            self?.handleConnection(connection)
        }

        stateLock.lock()
        self.listener = newListener
        stateLock.unlock()

        newListener.start(queue: queue)
        _ = readySem.wait(timeout: .now() + 3.0)
        if let err = startError {
            throw err
        }
    }

    public func stop() {
        stateLock.lock()
        listener?.cancel()
        listener = nil
        boundPort = 0
        isRunning = false
        stateLock.unlock()
    }

    private func handleConnection(_ connection: NWConnection) {
        connection.start(queue: queue)
        receiveHttpRequest(connection: connection, buffer: Data())
    }

    private func receiveHttpRequest(connection: NWConnection, buffer: Data) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 16384) { [weak self] data, _, isComplete, error in
            guard let self = self else {
                connection.cancel()
                return
            }
            if error != nil {
                connection.cancel()
                return
            }
            var accumulated = buffer
            if let data = data {
                accumulated.append(data)
            }
            if let headerEnd = accumulated.range(of: Data("\r\n\r\n".utf8)) {
                let headerData = accumulated.subdata(in: 0..<headerEnd.lowerBound)
                if let headerStr = String(data: headerData, encoding: .utf8) {
                    self.routeAndRespond(headerStr: headerStr, connection: connection)
                } else {
                    self.sendSimple(connection: connection, status: "400 Bad Request", body: Data("Bad Request".utf8), contentType: "text/plain")
                }
                return
            }
            if isComplete || accumulated.count > 65536 {
                connection.cancel()
                return
            }
            self.receiveHttpRequest(connection: connection, buffer: accumulated)
        }
    }

    private func routeAndRespond(headerStr: String, connection: NWConnection) {
        let lines = headerStr.components(separatedBy: "\r\n")
        guard let requestLine = lines.first else {
            sendSimple(connection: connection, status: "400 Bad Request", body: Data("Bad Request".utf8), contentType: "text/plain")
            return
        }
        let parts = requestLine.split(separator: " ")
        guard parts.count >= 2 else {
            sendSimple(connection: connection, status: "400 Bad Request", body: Data("Bad Request".utf8), contentType: "text/plain")
            return
        }

        let method = String(parts[0]).uppercased()
        let isHead = (method == "HEAD")
        if method != "GET" && !isHead {
            sendSimple(connection: connection, status: "405 Method Not Allowed", body: Data("Method Not Allowed".utf8), contentType: "text/plain")
            return
        }

        let rawTarget = String(parts[1])
        let pathOnly = rawTarget.split(separator: "?", maxSplits: 1).first.map(String.init) ?? rawTarget

        var rangeHeader: String?
        for line in lines.dropFirst() {
            if let sep = line.firstIndex(of: ":") {
                let k = line[..<sep].trimmingCharacters(in: .whitespaces).lowercased()
                if k == "range" {
                    rangeHeader = line[line.index(after: sep)...].trimmingCharacters(in: .whitespaces)
                    break
                }
            }
        }

        if pathOnly == "/offline.html" {
            if let url = locateAsset(named: "offline", ext: "html") {
                serveFile(url: url, contentType: "text/html; charset=utf-8", rangeHeader: rangeHeader, headOnly: isHead, connection: connection)
            } else {
                let fallback = Data("<!DOCTYPE html><html><body class=\"body\" data-nm-offline=\"1\" style=\"background:#121214;color:#fff;\"><div id=\"nm-offline-app\"></div></body></html>".utf8)
                sendSimple(connection: connection, status: "200 OK", body: isHead ? Data() : fallback, contentType: "text/html; charset=utf-8", contentLengthOverride: fallback.count)
            }
            return
        }

        if pathOnly == "/assets/hls.min.js" {
            if let url = locateAsset(named: "hls.min", ext: "js") {
                serveFile(url: url, contentType: "application/javascript; charset=utf-8", rangeHeader: rangeHeader, headOnly: isHead, connection: connection)
            } else {
                sendSimple(connection: connection, status: "404 Not Found", body: Data(), contentType: "text/plain")
            }
            return
        }

        if pathOnly.hasPrefix("/dl/") {
            let sub = String(pathOnly.dropFirst(4))
            let comps = sub.split(separator: "/", omittingEmptySubsequences: false).map(String.init)
            guard comps.count == 2,
                  let decodedId = comps[0].removingPercentEncoding,
                  let safeFile = PathSanitizer.sanitizeFileName(comps[1]) else {
                sendSimple(connection: connection, status: "400 Bad Request", body: Data(), contentType: "text/plain")
                return
            }
            let safeId = PathSanitizer.sanitizeIdentifier(decodedId)
            guard !safeId.isEmpty else {
                sendSimple(connection: connection, status: "400 Bad Request", body: Data(), contentType: "text/plain")
                return
            }
            let targetFile = downloadsRootDir
                .appendingPathComponent(safeId, isDirectory: true)
                .appendingPathComponent(safeFile, isDirectory: false)
            guard FileManager.default.fileExists(atPath: targetFile.path) else {
                sendSimple(connection: connection, status: "404 Not Found", body: Data(), contentType: "text/plain")
                return
            }
            serveFile(url: targetFile, contentType: mimeType(for: safeFile), rangeHeader: rangeHeader, headOnly: isHead, connection: connection)
            return
        }

        sendSimple(connection: connection, status: "404 Not Found", body: Data(), contentType: "text/plain")
    }

    private func locateAsset(named name: String, ext: String) -> URL? {
        if let dir = webAssetsDir {
            let candidate = dir.appendingPathComponent("\(name).\(ext)")
            if FileManager.default.fileExists(atPath: candidate.path) {
                return candidate
            }
        }
        return Bundle.main.url(forResource: name, withExtension: ext, subdirectory: "WebAssets")
            ?? Bundle.main.url(forResource: name, withExtension: ext)
    }

    private func mimeType(for filename: String) -> String {
        let lower = filename.lowercased()
        if lower.hasSuffix(".m3u8") { return "application/vnd.apple.mpegurl" }
        if lower.hasSuffix(".ts") { return "video/mp2t" }
        if lower.hasSuffix(".mp4") || lower.hasSuffix(".m4s") { return "video/mp4" }
        if lower.hasSuffix(".vtt") { return "text/vtt; charset=utf-8" }
        if lower.hasSuffix(".json") { return "application/json; charset=utf-8" }
        if lower.hasSuffix(".bin") || lower.hasSuffix(".key") { return "application/octet-stream" }
        return "application/octet-stream"
    }

    private func serveFile(url: URL, contentType: String, rangeHeader: String?, headOnly: Bool, connection: NWConnection) {
        do {
            let attrs = try FileManager.default.attributesOfItem(atPath: url.path)
            let fileSize = (attrs[.size] as? NSNumber)?.int64Value ?? 0

            var startOffset: Int64 = 0
            var endOffset: Int64 = max(0, fileSize - 1)
            var isPartial = false

            if let range = rangeHeader, fileSize > 0, let parsed = parseByteRange(range, totalSize: fileSize) {
                startOffset = parsed.lowerBound
                endOffset = parsed.upperBound
                isPartial = true
            } else if let range = rangeHeader, fileSize > 0, parseByteRange(range, totalSize: fileSize) == nil {
                var headers = "HTTP/1.1 416 Range Not Satisfiable\r\n"
                headers += "Content-Range: bytes */\(fileSize)\r\n"
                headers += "Connection: close\r\n\r\n"
                connection.send(content: Data(headers.utf8), completion: .contentProcessed { _ in connection.cancel() })
                return
            }

            let contentLength: Int64 = fileSize == 0 ? 0 : (endOffset - startOffset + 1)
            let statusLine = isPartial ? "206 Partial Content" : "200 OK"
            var headers = "HTTP/1.1 \(statusLine)\r\n"
            headers += "Content-Type: \(contentType)\r\n"
            headers += "Content-Length: \(contentLength)\r\n"
            headers += "Accept-Ranges: bytes\r\n"
            headers += "Access-Control-Allow-Origin: *\r\n"
            headers += "Cache-Control: no-cache\r\n"
            if isPartial {
                headers += "Content-Range: bytes \(startOffset)-\(endOffset)/\(fileSize)\r\n"
            }
            headers += "Connection: close\r\n\r\n"

            let headerBytes = Data(headers.utf8)
            if headOnly || contentLength == 0 {
                connection.send(content: headerBytes, completion: .contentProcessed { _ in connection.cancel() })
                return
            }

            let handle = try FileHandle(forReadingFrom: url)
            try handle.seek(toOffset: UInt64(startOffset))

            connection.send(content: headerBytes, completion: .contentProcessed { [weak self] err in
                if err != nil {
                    try? handle.close()
                    connection.cancel()
                    return
                }
                self?.streamFileChunks(handle: handle, remaining: contentLength, connection: connection)
            })
        } catch {
            sendSimple(connection: connection, status: "500 Internal Server Error", body: Data(), contentType: "text/plain")
        }
    }

    private func streamFileChunks(handle: FileHandle, remaining: Int64, connection: NWConnection) {
        if remaining <= 0 {
            try? handle.close()
            connection.cancel()
            return
        }
        let toRead = Int(min(Int64(65536), remaining))
        let chunk = (try? handle.read(upToCount: toRead)) ?? Data()
        if chunk.isEmpty {
            try? handle.close()
            connection.cancel()
            return
        }
        let nextRemaining = remaining - Int64(chunk.count)
        connection.send(content: chunk, completion: .contentProcessed { [weak self] err in
            if err != nil || nextRemaining <= 0 {
                try? handle.close()
                connection.cancel()
                return
            }
            self?.streamFileChunks(handle: handle, remaining: nextRemaining, connection: connection)
        })
    }

    private func parseByteRange(_ header: String, totalSize: Int64) -> ClosedRange<Int64>? {
        let lower = header.lowercased().trimmingCharacters(in: .whitespaces)
        guard lower.hasPrefix("bytes="), totalSize > 0 else { return nil }
        let spec = String(lower.dropFirst(6)).split(separator: ",", maxSplits: 1).first.map(String.init) ?? ""
        let parts = spec.split(separator: "-", maxSplits: 1, omittingEmptySubsequences: false).map(String.init)
        guard parts.count == 2 else { return nil }

        if parts[0].isEmpty {
            guard let suffix = Int64(parts[1]), suffix > 0 else { return nil }
            let start = max(0, totalSize - suffix)
            return start...(totalSize - 1)
        }
        guard let start = Int64(parts[0]), start >= 0, start < totalSize else { return nil }
        if parts[1].isEmpty {
            return start...(totalSize - 1)
        }
        guard let reqEnd = Int64(parts[1]), reqEnd >= start else { return nil }
        let end = min(reqEnd, totalSize - 1)
        return start...end
    }

    private func sendSimple(connection: NWConnection, status: String, body: Data, contentType: String, contentLengthOverride: Int? = nil) {
        let len = contentLengthOverride ?? body.count
        var headers = "HTTP/1.1 \(status)\r\n"
        headers += "Content-Type: \(contentType)\r\n"
        headers += "Content-Length: \(len)\r\n"
        headers += "Access-Control-Allow-Origin: *\r\n"
        headers += "Connection: close\r\n\r\n"
        var payload = Data(headers.utf8)
        payload.append(body)
        connection.send(content: payload, completion: .contentProcessed { _ in
            connection.cancel()
        })
    }
}
