import Foundation
import Core
import Networking

public protocol NotificationsRepository {
    func notifications() async throws -> [NotificationItem]
}

public final class MockNotificationsRepository: NotificationsRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func notifications() async throws -> [NotificationItem] {
        try await apiClient.request(.init(path: "/notifications", method: .get))
    }
}
