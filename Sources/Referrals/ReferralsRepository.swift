import Foundation
import Core
import Networking

public protocol ReferralsRepository {
    func status() async throws -> ReferralStatus
}

public final class MockReferralsRepository: ReferralsRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func status() async throws -> ReferralStatus {
        try await apiClient.request(.init(path: "/referrals", method: .get))
    }
}
