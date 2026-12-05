import Foundation

/// このアプリの著作権表示。ホームの下端に出す
enum AppCopyright {
    /// 著作権表示。App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）と同じにする。決まった書き方なので訳さない
    static let notice = "© 2026 Takumi Muraishi"

    /// 著作権表示の下に出す説明（無断で複製・改変・再配布できないこと）
    static let explanation = LocalizedStringResource(
        "This app's code, artwork and text are protected by copyright and may not be copied, modified or redistributed without permission.",
        comment: "ホームの下端の著作権表示の下に出す説明"
    )
}
