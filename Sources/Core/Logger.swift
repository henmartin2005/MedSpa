import Foundation

public struct SecureLogger {
    public static func info(_ message: String) {
        print("[INFO] \(message)")
    }

    public static func warning(_ message: String) {
        print("[WARN] \(message)")
    }

    public static func error(_ message: String) {
        print("[ERROR] \(message)")
    }

    public static func redacted(_ message: String) {
        print("[REDACTED] \(message)")
    }
}
