import Foundation
import os

/// アプリ全体のログ出力を一元管理するロガー
enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.sabakinavi.app"

    static let general = Logger(subsystem: subsystem, category: "General")
    static let handsFree = Logger(subsystem: subsystem, category: "HandsFree")
    static let camera = Logger(subsystem: subsystem, category: "FishCamera")
    static let journal = Logger(subsystem: subsystem, category: "Journal")
    static let store = Logger(subsystem: subsystem, category: "StoreKit")
}
