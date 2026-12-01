import XCTest
@testable import NetMirror

final class NetMirrorCoreTests: XCTestCase {
    private var tempRoot: URL!
    private var defaults: UserDefaults!
    private var suiteName: String!

    override func setUp() {
        super.setUp()
        suiteName = "app.netmirror.tests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)!
        tempRoot = FileManager.default.temporaryDirectory
            .appendingPathComponent("NetMirrorTests-\(UUID().uuidString)", isDirectory: true)
        try? FileManager.default.createDirectory(at: tempRoot, withIntermediateDirectories: true)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        try? FileManager.default.removeItem(at: tempRoot)
        super.tearDown()
    }

    // MARK: - Path Security & Sanitization

    func testPathSanitizerBlocksTraversalAndSeparators() {
        XCTAssertEqual(PathSanitizer.sanitizeIdentifier("../etc/passwd"), "___etc_passwd")
        XCTAssertEqual(PathSanitizer.sanitizeIdentifier("post_123-1080p"), "post_123-1080p")
        XCTAssertEqual(PathSanitizer.sanitizeIdentifier("   "), "")

        XCTAssertNil(PathSanitizer.sanitizeFileName("../secret.json"))
        XCTAssertNil(PathSanitizer.sanitizeFileName("sub/file.ts"))
        XCTAssertNil(PathSanitizer.sanitizeFileName("%2e%2e/key.bin"))
        XCTAssertEqual(PathSanitizer.sanitizeFileName("v_00001.ts"), "v_00001.ts")
    }

    // MARK: - HLS Manifest & fMP4 Generation

    func testHlsMediaPlaylistGenerationForMpegTs() {
        let playlist = HLSManifestBuilder.buildMediaPlaylist(
            prefix: "v_",
            segmentCount: 2,
            durations: [5.2, 6.4],
            keyFileName: "v_key.bin",
            keyMethod: "AES-128",
            keyIv: "0x0001",
            firstSegmentIsFmp4Init: false
        )
        XCTAssertTrue(playlist.contains("#EXTM3U"))
        XCTAssertTrue(playlist.contains("#EXT-X-VERSION:3"))
        XCTAssertTrue(playlist.contains("#EXT-X-TARGETDURATION:7"))
        XCTAssertTrue(playlist.contains("#EXT-X-KEY:METHOD=AES-128,URI=\"v_key.bin\",IV=0x0001"))
        XCTAssertTrue(playlist.contains("#EXTINF:5.200000,\nv_00000.ts"))
        XCTAssertTrue(playlist.contains("#EXTINF:6.400000,\nv_00001.ts"))
        XCTAssertTrue(playlist.hasSuffix("#EXT-X-ENDLIST\n"))
    }

    func testHlsMediaPlaylistDetectsAndMapsFmp4Init() {
        var initBox = Data([0x00, 0x00, 0x00, 0x18])
        initBox.append(contentsOf: "ftypisom".utf8)
        XCTAssertTrue(HLSManifestBuilder.isFmp4InitData(initBox))

        let tsPacket = Data([0x47, 0x40, 0x00, 0x10, 0x00, 0x00, 0xB0, 0x0D])
        XCTAssertFalse(HLSManifestBuilder.isFmp4InitData(tsPacket))

        let playlist = HLSManifestBuilder.buildMediaPlaylist(
            prefix: "v_",
            segmentCount: 3,
            durations: [0.1, 4.0, 4.5],
            keyFileName: nil,
            keyMethod: nil,
            keyIv: nil,
            firstSegmentIsFmp4Init: true
        )
        XCTAssertTrue(playlist.contains("#EXT-X-VERSION:7"))
        XCTAssertTrue(playlist.contains("#EXT-X-MAP:URI=\"v_00000.ts\""))
        XCTAssertFalse(playlist.contains("#EXTINF:0.100000"))
        XCTAssertTrue(playlist.contains("v_00001.ts"))
        XCTAssertTrue(playlist.contains("v_00002.ts"))
    }

    func testHlsMasterPlaylistAudioGroup() {
        let withAudio = HLSManifestBuilder.buildMasterPlaylist(hasAudioTrack: true, audioLang: "en", audioLabel: "English")
        XCTAssertTrue(withAudio.contains("#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"aac\",LANGUAGE=\"en\",NAME=\"English\",AUTOSELECT=YES,DEFAULT=YES,URI=\"audio.m3u8\""))
        XCTAssertTrue(withAudio.contains("#EXT-X-STREAM-INF:BANDWIDTH=1200000,AUDIO=\"aac\""))
        XCTAssertTrue(withAudio.contains("video.m3u8"))

        let videoOnly = HLSManifestBuilder.buildMasterPlaylist(hasAudioTrack: false, audioLang: "und", audioLabel: "Audio")
        XCTAssertFalse(videoOnly.contains("AUDIO=\"aac\""))
        XCTAssertTrue(videoOnly.contains("video.m3u8"))
    }

    // MARK: - GitHub Atom Feed Release Parser

    func testGithubAtomParserExtractsReleaseMetadataAndIpaAsset() throws {
        let xml = """
        <feed>
          <entry>
            <id>tag:github.com,2008:Repository/1/v3.7.0</id>
            <updated>2026-12-02T10:00:00Z</updated>
            <link rel="alternate" type="text/html" href="https://github.com/smartworldarafath/Netmirror/releases/tag/v3.7.0"/>
            <title>NetMirror v3.7.0 (iPadOS)</title>
            <content type="html">&lt;p&gt;ProMotion 120Hz &amp;amp; Liquid Glass&lt;/p&gt;</content>
          </entry>
        </feed>
        """
        let jsonStr = try XCTUnwrap(GithubReleaseParser.parseAtomFeedToReleaseJson(xml: xml, preferredAssetExtension: ".ipa"))
        let obj = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(jsonStr.utf8)) as? [String: Any])
        XCTAssertEqual(obj["ok"] as? Bool, true)
        XCTAssertEqual(obj["tag_name"] as? String, "v3.7.0")
        XCTAssertEqual(obj["name"] as? String, "NetMirror v3.7.0 (iPadOS)")
        XCTAssertEqual(obj["body"] as? String, "ProMotion 120Hz & Liquid Glass")
        let assets = try XCTUnwrap(obj["assets"] as? [[String: Any]])
        XCTAssertEqual(assets.first?["name"] as? String, "NetMirror_v3.7.0-iOS.ipa")
    }

    // MARK: - LocalMediaServer HTTP Range & Traversal

    func testLocalMediaServerServesFilesAndPartialRangesSafely() async throws {
        let dlDir = tempRoot.appendingPathComponent("downloads", isDirectory: true)
        let jobDir = dlDir.appendingPathComponent("movie_101", isDirectory: true)
        try FileManager.default.createDirectory(at: jobDir, withIntermediateDirectories: true)
        let sampleFile = jobDir.appendingPathComponent("media.mp4")
        try Data("0123456789ABCDEF".utf8).write(to: sampleFile)

        let server = LocalMediaServer(downloadsRootDir: dlDir)
        try server.start()
        defer { server.stop() }

        XCTAssertTrue(server.baseUrl.hasPrefix("http://127.0.0.1:"))

        var rangeReq = URLRequest(url: URL(string: "\(server.baseUrl)/dl/movie_101/media.mp4")!)
        rangeReq.setValue("bytes=4-9", forHTTPHeaderField: "Range")
        let (data, response) = try await URLSession.shared.data(for: rangeReq)
        let http = try XCTUnwrap(response as? HTTPURLResponse)
        XCTAssertEqual(http.statusCode, 206)
        XCTAssertEqual(http.value(forHTTPHeaderField: "Content-Range"), "bytes 4-9/16")
        XCTAssertEqual(String(data: data, encoding: .utf8), "456789")

        // Traversal check
        let badUrl = URL(string: "\(server.baseUrl)/dl/movie_101/%2e%2e%2fsecret.txt")!
        let (_, badResp) = try await URLSession.shared.data(from: badUrl)
        let badHttp = try XCTUnwrap(badResp as? HTTPURLResponse)
        XCTAssertEqual(badHttp.statusCode, 400)
    }

    // MARK: - Bridge Contract & Download Policy

    func testBridgePromptDispatchAndNetworkPolicyTransitions() throws {
        let dlDir = tempRoot.appendingPathComponent("dl_engine", isDirectory: true)
        let server = LocalMediaServer(downloadsRootDir: dlDir)
        try server.start()
        defer { server.stop() }

        let engine = DownloadEngine(rootDir: dlDir, server: server, defaults: defaults)
        let mockHost = MockHostDelegate()
        let bridge = NetMirrorBridge(downloadEngine: engine, server: server, host: mockHost, defaults: defaults)

        // UI Prefs round-trip via prompt protocol
        let savePrompt = "__NM_BRIDGE__:" + "{\"method\":\"saveUiPrefs\",\"args\":[\"{\\\"refreshRate\\\":120}\"]}"
        _ = bridge.handlePromptPayload(savePrompt)
        let getPrompt = "__NM_BRIDGE__:" + "{\"method\":\"getUiPrefs\",\"args\":[]}"
        let encodedGet = try XCTUnwrap(bridge.handlePromptPayload(getPrompt))
        let decodedGet = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(encodedGet.utf8)) as? [String: Any])
        XCTAssertEqual(decodedGet["v"] as? String, "{\"refreshRate\":120}")

        // Network policy blocks cellular when disabled
        _ = engine.setDownloadNetworkPrefsJson("{\"allowWifi\":true,\"allowCellular\":false}")
        engine.updateNetworkStateForTesting(online: true, isWifi: false, isCellular: true)

        let spec = """
        {
          "id": "show_77_HD",
          "postId": "77",
          "type": "movie",
          "title": "Test Title",
          "isMp4": false,
          "videoSegUrls": ["https://example.invalid/seg0.ts"],
          "vttText": "WEBVTT\\n\\n00:00:01.000 --> 00:00:03.000\\nHello"
        }
        """
        let startRes = bridge.dispatch(method: "startMediaDownload", args: [spec]) as? String
        XCTAssertTrue(startRes?.hasPrefix("WAIT:") == true)
        XCTAssertEqual(bridge.dispatch(method: "getDownloadedSubtitleVtt", args: ["show_77_HD"]) as? String,
                       "WEBVTT\n\n00:00:01.000 --> 00:00:03.000\nHello")

        // Delete cleans up item
        _ = bridge.dispatch(method: "deleteMediaDownloads", args: ["[\"show_77_HD\"]"])
        let listRaw = try XCTUnwrap(bridge.dispatch(method: "getMediaDownloads", args: []) as? String)
        let env = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(listRaw.utf8)) as? [String: Any])
        let items = try XCTUnwrap(env["items"] as? [[String: Any]])
        XCTAssertTrue(items.isEmpty)
    }

    func testBootstrapResolverDecodesDomainsAndCheckPayload() {
        XCTAssertEqual(BootstrapResolver.encodedBootstrapDomains.count, 24)
        XCTAssertEqual(
            BootstrapResolver.decodeBase64String(BootstrapResolver.encodedBootstrapDomains[0]),
            "https://mobiledetects.com"
        )
        let encodedHome = Data("https://net52.cc/mobile/home?app=1".utf8).base64EncodedString()
        let validPayload = Data("{\"token_hash\":\"\(encodedHome)\"}".utf8)
        XCTAssertEqual(
            BootstrapResolver.parseHomeUrl(fromCheckJsonData: validPayload)?.absoluteString,
            "https://net52.cc/mobile/home?app=1"
        )

        let invalidScheme = Data("{\"token_hash\":\"\(Data("javascript:alert(1)".utf8).base64EncodedString())\"}".utf8)
        XCTAssertNil(BootstrapResolver.parseHomeUrl(fromCheckJsonData: invalidScheme))
    }

    func testDocumentStartShimDefinesReactNativeAndIosFlags() {
        let script = NetMirrorBridge.generateDocumentStartShimScript(isDarkMode: true)
        XCTAssertTrue(script.contains("window.__NM_IOS__ = true"))
        XCTAssertTrue(script.contains("window.__NM_IOS_DARK__ = true"))
        XCTAssertTrue(script.contains("window.ReactNativeWebView"))
        XCTAssertTrue(script.contains("window.NetMirrorNative = bridge"))
    }
}

private final class MockHostDelegate: NetMirrorHostDelegate {
    func hostExitApp() {}
    func hostDownloadUpdate(url: String) {}
    func hostShareText(_ text: String) {}
    func hostIsSystemDarkMode() -> Bool { true }
    func hostEnterVideoPlayer() {}
    func hostExitVideoPlayer() {}
    func hostToggleVideoOrientation() -> Bool { false }
    func hostGetCurrentRefreshRate() -> Int { 120 }
    func hostGetSupportedRefreshRatesJson() -> String { "[60,120]" }
    func hostSetRefreshRate(_ hz: Int) -> Bool { true }
    func hostShowToast(_ message: String) {}
    func hostTryGoOnline() {}
}
