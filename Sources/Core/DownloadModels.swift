import Foundation

public enum PathSanitizer {
    public static func sanitizeIdentifier(_ raw: String) -> String {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "" }
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")
        let mapped = trimmed.unicodeScalars.map { allowed.contains($0) ? Character($0) : "_" }
        let out = String(mapped)
        if out.isEmpty || out.allSatisfy({ $0 == "_" }) {
            return ""
        }
        return String(out.prefix(120))
    }

    public static func sanitizeFileName(_ raw: String) -> String? {
        let decoded = raw.removingPercentEncoding ?? raw
        let trimmed = decoded.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty,
              !trimmed.contains(".."),
              !trimmed.contains("/"),
              !trimmed.contains("\\"),
              trimmed != "." else {
            return nil
        }
        return trimmed
    }
}

public struct DownloadNetworkPrefs: Codable, Equatable {
    public var allowWifi: Bool
    public var allowCellular: Bool

    public init(allowWifi: Bool = true, allowCellular: Bool = true) {
        self.allowWifi = allowWifi
        self.allowCellular = allowCellular
    }

    public func allows(isWifi: Bool, isCellular: Bool) -> Bool {
        if isWifi { return allowWifi }
        if isCellular { return allowCellular }
        return allowWifi || allowCellular
    }
}

public struct DownloadSpec: Codable {
    public var id: String
    public var postId: String?
    public var epId: String?
    public var type: String?
    public var title: String?
    public var seriesTitle: String?
    public var season: String?
    public var epNum: String?
    public var epTitle: String?
    public var year: String?
    public var runtime: String?
    public var match: String?
    public var ua: String?
    public var desc: String?
    public var cast: String?
    public var poster: String?
    public var vPoster: String?
    public var ott: String?
    public var qualityLabel: String?
    public var audioLabel: String?
    public var subLabel: String?
    public var isMp4: Bool?
    public var mp4Url: String?
    public var videoSegUrls: [String]?
    public var audioSegUrls: [String]?
    public var videoDurations: [Double]?
    public var audioDurations: [Double]?
    public var videoKeyUrl: String?
    public var videoKeyMethod: String?
    public var videoKeyIv: String?
    public var audioKeyUrl: String?
    public var audioKeyMethod: String?
    public var audioKeyIv: String?
    public var audioLang: String?
    public var estBytes: Int64?
    public var vttText: String?
    public var uaHeader: String?
    public var cookies: String?
    public var referer: String?
}

public struct DownloadItemMeta: Codable, Equatable {
    public var id: String
    public var postId: String
    public var epId: String
    public var type: String
    public var title: String
    public var seriesTitle: String
    public var season: String
    public var epNum: String
    public var epTitle: String
    public var year: String
    public var runtime: String
    public var match: String
    public var ua: String
    public var desc: String
    public var cast: String
    public var poster: String
    public var vPoster: String
    public var ott: String
    public var qualityLabel: String
    public var audioLabel: String
    public var audioLang: String
    public var subLabel: String
    public var isMp4: Bool
    public var status: String
    public var waitingNetwork: Bool
    public var errorMsg: String
    public var estTotalBytes: Int64
    public var downloadedBytes: Int64
    public var totalSegs: Int
    public var completedSegs: Int
    public var speedBps: Int64
    public var hasSubtitle: Bool
    public var createdAtMs: Int64
}

public struct DownloadsEnvelope: Codable {
    public var serverUrl: String
    public var items: [DownloadItemMeta]
}

public enum HLSManifestBuilder {
    public static func isFmp4InitData(_ data: Data) -> Bool {
        guard data.count >= 8 else { return false }
        let boxType = String(decoding: data[4..<8], as: UTF8.self)
        return boxType == "ftyp" || boxType == "styp" || boxType == "moov" || boxType == "sidx"
    }

    public static func buildMediaPlaylist(
        prefix: String,
        segmentCount: Int,
        durations: [Double],
        keyFileName: String?,
        keyMethod: String?,
        keyIv: String?,
        firstSegmentIsFmp4Init: Bool = false
    ) -> String {
        let safePrefix = prefix
        let effectiveStart = (firstSegmentIsFmp4Init && segmentCount > 1) ? 1 : 0
        var maxDur = 6.0
        for idx in effectiveStart..<segmentCount {
            if idx < durations.count, durations[idx].isFinite, durations[idx] > maxDur {
                maxDur = durations[idx]
            }
        }
        let targetDur = max(1, Int(ceil(maxDur)))
        let version = firstSegmentIsFmp4Init ? 7 : 3

        var lines: [String] = [
            "#EXTM3U",
            "#EXT-X-VERSION:\(version)",
            "#EXT-X-TARGETDURATION:\(targetDur)",
            "#EXT-X-MEDIA-SEQUENCE:0",
            "#EXT-X-PLAYLIST-TYPE:VOD"
        ]

        if let keyFile = keyFileName, !keyFile.isEmpty {
            let method = (keyMethod?.isEmpty == false) ? keyMethod! : "AES-128"
            var keyLine = "#EXT-X-KEY:METHOD=\(method),URI=\"\(keyFile)\""
            if let iv = keyIv, !iv.isEmpty {
                keyLine += ",IV=\(iv)"
            }
            lines.append(keyLine)
        }

        if firstSegmentIsFmp4Init, segmentCount > 0 {
            let initName = String(format: "%@%05d.ts", safePrefix, 0)
            lines.append("#EXT-X-MAP:URI=\"\(initName)\"")
        }

        for idx in effectiveStart..<segmentCount {
            let dur = (idx < durations.count && durations[idx].isFinite && durations[idx] > 0) ? durations[idx] : 6.0
            lines.append(String(format: "#EXTINF:%.6f,", dur))
            lines.append(String(format: "%@%05d.ts", safePrefix, idx))
        }

        lines.append("#EXT-X-ENDLIST")
        return lines.joined(separator: "\n") + "\n"
    }

    public static func buildMasterPlaylist(hasAudioTrack: Bool, audioLang: String, audioLabel: String) -> String {
        var lines: [String] = [
            "#EXTM3U",
            "#EXT-X-VERSION:4",
            "#EXT-X-INDEPENDENT-SEGMENTS"
        ]
        if hasAudioTrack {
            let cleanLang = audioLang.replacingOccurrences(of: "\"", with: "")
            let cleanName = audioLabel.replacingOccurrences(of: "\"", with: "")
            lines.append("#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"aac\",LANGUAGE=\"\(cleanLang)\",NAME=\"\(cleanName)\",AUTOSELECT=YES,DEFAULT=YES,URI=\"audio.m3u8\"")
            lines.append("#EXT-X-STREAM-INF:BANDWIDTH=1200000,AUDIO=\"aac\"")
        } else {
            lines.append("#EXT-X-STREAM-INF:BANDWIDTH=1200000")
        }
        lines.append("video.m3u8")
        return lines.joined(separator: "\n") + "\n"
    }
}

public enum GithubReleaseParser {
    public static func parseAtomFeedToReleaseJson(xml: String, preferredAssetExtension: String = ".ipa") -> String? {
        guard let entryRange = firstMatch(in: xml, pattern: "<entry>([\\s\\S]*?)</entry>") else {
            return nil
        }
        let entry = entryRange
        let tag = firstMatch(in: entry, pattern: "/releases/tag/([^\"<\\s]+)") ?? ""
        let rawTitle = firstMatch(in: entry, pattern: "<title[^>]*>([\\s\\S]*?)</title>") ?? tag
        let rawUpdated = firstMatch(in: entry, pattern: "<updated[^>]*>([\\s\\S]*?)</updated>") ?? ""
        let rawContent = firstMatch(in: entry, pattern: "<content[^>]*>([\\s\\S]*?)</content>") ?? ""

        let title = unescapeHtml(rawTitle).trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanTag = tag.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTag.isEmpty || !title.isEmpty else { return nil }

        let bodyText = unescapeHtml(stripHtmlTags(unescapeHtml(rawContent))).trimmingCharacters(in: .whitespacesAndNewlines)
        let releaseUrl = cleanTag.isEmpty
            ? "https://github.com/smartworldarafath/Netmirror/releases"
            : "https://github.com/smartworldarafath/Netmirror/releases/tag/\(cleanTag)"

        let safeTag = cleanTag.isEmpty ? title : cleanTag
        let assetName = preferredAssetExtension == ".ipa"
            ? "NetMirror_\(safeTag)-iOS.ipa"
            : "NetMirror_\(safeTag).apk"
        let assetUrl = cleanTag.isEmpty
            ? releaseUrl
            : "https://github.com/smartworldarafath/Netmirror/releases/download/\(cleanTag)/\(assetName)"

        let payload: [String: Any] = [
            "ok": true,
            "tag_name": safeTag,
            "name": title.isEmpty ? safeTag : title,
            "body": bodyText,
            "html_url": releaseUrl,
            "published_at": rawUpdated.trimmingCharacters(in: .whitespacesAndNewlines),
            "assets": [
                [
                    "name": assetName,
                    "browser_download_url": assetUrl
                ]
            ]
        ]

        guard let data = try? JSONSerialization.data(withJSONObject: payload, options: []),
              let json = String(data: data, encoding: .utf8) else {
            return nil
        }
        return json
    }

    private static func firstMatch(in text: String, pattern: String) -> String? {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: []) else { return nil }
        let nsRange = NSRange(text.startIndex..<text.endIndex, in: text)
        guard let match = regex.firstMatch(in: text, options: [], range: nsRange),
              match.numberOfRanges > 1,
              let captureRange = Range(match.range(at: 1), in: text) else {
            return nil
        }
        return String(text[captureRange])
    }

    private static func unescapeHtml(_ s: String) -> String {
        return s
            .replacingOccurrences(of: "&lt;", with: "<")
            .replacingOccurrences(of: "&gt;", with: ">")
            .replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&#39;", with: "'")
            .replacingOccurrences(of: "&amp;", with: "&")
    }

    private static func stripHtmlTags(_ s: String) -> String {
        let withNewlines = s
            .replacingOccurrences(of: "<br\\s*/?>", with: "\n", options: .regularExpression)
            .replacingOccurrences(of: "</(p|li|h[1-6]|div)>", with: "\n", options: .regularExpression)
        return withNewlines.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }
}
