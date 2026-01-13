import Foundation
import Core
import Networking

public protocol ChatRepository {
    func messages() async throws -> [ChatMessage]
    func send(message: String) async throws
}

public final class MockChatRepository: ChatRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func messages() async throws -> [ChatMessage] {
        try await apiClient.request(.init(path: "/chat/messages", method: .get))
    }

    public func send(message: String) async throws {
        _ = try await apiClient.request(.init(path: "/chat/send", method: .post)) as EmptyResponse
    }
}
