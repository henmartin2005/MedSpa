import Foundation

public struct AnalyticsEvent {
    public let name: String
    public let properties: [String: String]

    public init(name: String, properties: [String: String] = [:]) {
        self.name = name
        self.properties = properties
    }
}

public protocol AnalyticsTracking {
    func track(_ event: AnalyticsEvent)
}

public final class InMemoryAnalyticsTracker: AnalyticsTracking {
    public private(set) var events: [AnalyticsEvent] = []

    public init() {}

    public func track(_ event: AnalyticsEvent) {
        events.append(event)
        SecureLogger.info("Tracked event: \(event.name)")
    }
}
