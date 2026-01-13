import Foundation
import Core
import Networking

public protocol ProfileRepository {
    func consents() async throws -> [Consent]
}

public final class MockProfileRepository: ProfileRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func consents() async throws -> [Consent] {
        return [
            Consent(title: "Treatment consent", accepted: true),
            Consent(title: "Photo consent", accepted: false)
        ]
    }
}
