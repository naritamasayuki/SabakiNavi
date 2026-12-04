import Foundation

/// 多言語対応（L10n）およびロケール依存の音声・日時フォーマットを支援するヘルパー
enum L10n {
    /// Localizable.strings からローカライズ文字列を取得
    static func string(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }

    /// フォーマット引数付きのローカライズ文字列を取得
    static func format(_ key: String, _ args: CVarArg...) -> String {
        let format = NSLocalizedString(key, comment: "")
        return String(format: format, locale: Locale.current, arguments: args)
    }

    /// 現在の端末ロケールに適した音声合成・音声認識用ロケール識別子を返す
    static func speechLocaleIdentifier(for locale: Locale = .current) -> String {
        let identifier = locale.identifier.lowercased()
        let lang = locale.language.languageCode?.identifier.lowercased() ?? ""

        if lang == "ja" || identifier.hasPrefix("ja") {
            return "ja-JP"
        }
        if lang == "zh" || identifier.hasPrefix("zh") {
            if identifier.contains("hant") || identifier.contains("tw") || identifier.contains("hk") || identifier.contains("mo") {
                return "zh-TW"
            }
            return "zh-CN"
        }
        return "en-US"
    }

    /// ロケールに応じた月表示（例: "4月" / "Apr"）を返す
    static func shortMonthName(month: Int, locale: Locale = .current) -> String {
        guard (1...12).contains(month) else { return "\(month)" }
        let formatter = DateFormatter()
        formatter.locale = locale
        return formatter.shortMonthSymbols[month - 1]
    }
}
