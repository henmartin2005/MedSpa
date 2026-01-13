import Foundation
import Core
import Networking

public protocol MembershipsRepository {
    func status() async throws -> MembershipStatus
    func plans() async throws -> [MembershipPlan]
}

public final class MockMembershipsRepository: MembershipsRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func status() async throws -> MembershipStatus {
        try await apiClient.request(.init(path: "/membership/status", method: .get))
    }

    public func plans() async throws -> [MembershipPlan] {
        return .mock
    }
}
