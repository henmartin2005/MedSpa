import XCTest
import Core
@testable import Networking

final class MockAPIClientTests: XCTestCase {
    func testMockLoginReturnsToken() async throws {
        let client = MockAPIClient()
        let response: AuthResponse = try await client.request(.init(path: "/auth/login", method: .post))
        XCTAssertFalse(response.token.isEmpty)
    }

    func testMockServicesReturnsList() async throws {
        let client = MockAPIClient()
        let services: [Service] = try await client.request(.init(path: "/services", method: .get))
        XCTAssertFalse(services.isEmpty)
    }

    func testMockNotificationsReturnsItems() async throws {
        let client = MockAPIClient()
        let notifications: [NotificationItem] = try await client.request(.init(path: "/notifications", method: .get))
        XCTAssertEqual(notifications.count, 2)
    }
}
