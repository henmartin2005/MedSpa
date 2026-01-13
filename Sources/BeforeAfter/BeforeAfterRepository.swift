import Foundation
import Core
import Networking

public protocol BeforeAfterRepository {
    func gallery() async throws -> [BeforeAfterPhoto]
}

public final class MockBeforeAfterRepository: BeforeAfterRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func gallery() async throws -> [BeforeAfterPhoto] {
        try await apiClient.request(.init(path: "/beforeafter", method: .get))
    }
}
