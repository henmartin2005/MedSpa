import Foundation
import Core

public protocol APIClient {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
    func requestVoid(_ endpoint: Endpoint) async throws
}

public struct Endpoint {
    public let path: String
    public let method: HTTPMethod
    public let body: Data?

    public init(path: String, method: HTTPMethod, body: Data? = nil) {
        self.path = path
        self.method = method
        self.body = body
    }
}

public enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

public final class MockAPIClient: APIClient {
    private let mockStore: MockStore

    public init(mockStore: MockStore = MockStore()) {
        self.mockStore = mockStore
    }

    public func request<T>(_ endpoint: Endpoint) async throws -> T where T: Decodable {
        try await Task.sleep(nanoseconds: 200_000_000)
        return try mockStore.response(for: endpoint)
    }

    public func requestVoid(_ endpoint: Endpoint) async throws {
        _ = try await request(endpoint) as EmptyResponse
    }
}

public struct EmptyResponse: Codable {
    public init() {}
}

public struct APIRequestError: Error {
    public let message: String
}
