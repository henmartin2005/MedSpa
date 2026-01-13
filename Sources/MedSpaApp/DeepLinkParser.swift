import Foundation
import Core

enum DeepLinkParser {
    static func parse(url: URL) -> DeepLink? {
        guard url.scheme == "app" else { return nil }
        switch url.host {
        case "booking":
            return .booking
        case "appointments":
            if let id = url.pathComponents.dropFirst().first, let uuid = UUID(uuidString: id) {
                return .appointment(uuid)
            }
            return nil
        case "membership":
            return .membership
        case "referral":
            return .referral
        default:
            return nil
        }
    }
}
