@testable import Barless
import Foundation
import Testing

/// アプリ内の著作権表示
struct AppCopyrightTests {
    @Test
    func noticeIsFixed() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
    }

    /// App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）と同じであること
    @Test
    func noticeMatchesAppStoreMetadata() throws {
        // このファイルの場所からリポジトリの直下をたどる
        let metadataURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("AppStore/metadata/shared.json")
        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: metadataURL))
        let metadata = try #require(object as? [String: Any])
        #expect(metadata["copyright"] as? String == AppCopyright.notice)
    }

    /// 説明は、英語と日本語の両方で出る
    @Test
    func explanationIsLocalized() {
        var english = AppCopyright.explanation
        english.locale = Locale(identifier: "en")
        #expect(String(localized: english).hasPrefix("This app's code, artwork and text are protected by copyright"))

        var japanese = AppCopyright.explanation
        japanese.locale = Locale(identifier: "ja")
        #expect(String(localized: japanese) == "このアプリのプログラム・絵・文章は著作権で保護されていて、許可なく複製・改変・再配布はできません")
    }
}
