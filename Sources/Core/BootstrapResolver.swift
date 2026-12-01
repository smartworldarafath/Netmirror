import Foundation

public enum BootstrapResolver {
    public static let fallbackHomeUrl = URL(string: "https://net52.cc/mobile/home?app=1")!

    /// Exact Android bootstrap domain list (`_closure2_slot41` in `index.android.bundle`).
    public static let encodedBootstrapDomains: [String] = [
        "aHR0cHM6Ly9tb2JpbGVkZXRlY3RzLmNvbQ==",
        "aHR0cHM6Ly9tb2JpbGVkZXRlY3QuYXBw",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LmFydA==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LmNj",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LmNsaWNr",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0Lmluaw==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LmxpdmU=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnBybw==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnNob3A=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnNpdGU=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnNwYWNl",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnN0b3Jl",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0LnZpcA==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0Lndpa2k=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0Lnh5eg==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5hcnQ=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5jYw==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5pbmZv",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5pbms=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5saXZl",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5wcm8=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy5zdG9yZQ==",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy50b3A=",
        "aHR0cHM6Ly9tb2JpZGV0ZWN0cy54eXo="
    ]

    public static func decodeBase64String(_ b64: String) -> String? {
        let trimmed = b64.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, let data = Data(base64Encoded: trimmed) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    public static func parseHomeUrl(fromCheckJsonData data: Data) -> URL? {
        guard let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let encodedHash = obj["token_hash"] as? String,
              let decodedUrlStr = decodeBase64String(encodedHash)?
                .trimmingCharacters(in: .whitespacesAndNewlines),
              let url = URL(string: decodedUrlStr),
              let scheme = url.scheme?.lowercased(),
              scheme == "https" || scheme == "http" else {
            return nil
        }
        return url
    }

    public static func resolveHomeUrl(completion: @escaping (URL) -> Void) {
        let candidates = encodedBootstrapDomains.compactMap { decodeBase64String($0) }
        tryNextCandidate(candidates: candidates, index: 0, completion: completion)
    }

    private static func tryNextCandidate(candidates: [String], index: Int, completion: @escaping (URL) -> Void) {
        guard index < candidates.count else {
            completion(fallbackHomeUrl)
            return
        }
        let base = candidates[index]
        guard let checkUrl = URL(string: "\(base)/check.php") else {
            tryNextCandidate(candidates: candidates, index: index + 1, completion: completion)
            return
        }
        var req = URLRequest(url: checkUrl)
        req.timeoutInterval = 3.5
        req.cachePolicy = .reloadIgnoringLocalCacheData
        req.setValue("no-cache", forHTTPHeaderField: "Cache-Control")
        req.setValue("no-cache", forHTTPHeaderField: "Pragma")
        req.setValue("0", forHTTPHeaderField: "Expires")

        URLSession.shared.dataTask(with: req) { data, response, err in
            if err == nil,
               let http = response as? HTTPURLResponse,
               http.statusCode < 400,
               let data = data,
               let resolved = parseHomeUrl(fromCheckJsonData: data) {
                completion(resolved)
                return
            }
            tryNextCandidate(candidates: candidates, index: index + 1, completion: completion)
        }.resume()
    }
}
