import Foundation
import Core
import Networking

public protocol AuthRepository {
    func login(email: String, password: String) async throws -> User
    func signup(email: String, password: String, firstName: String, lastName: String) async throws -> User
    func logout() async
    func refreshToken() async throws
    func currentUser() async throws -> User
}

public final class MockAuthRepository: AuthRepository {
    private let apiClient: APIClient
    private let tokenStore: TokenStore

    public init(apiClient: APIClient, tokenStore: TokenStore) {
        self.apiClient = apiClient
        self.tokenStore = tokenStore
    }

    public func login(email: String, password: String) async throws -> User {
        let response: AuthResponse = try await apiClient.request(.init(path: "/auth/login", method: .post))
        try tokenStore.save(token: response.token, refreshToken: response.refreshToken)
        return User.mock
    }

    public func signup(email: String, password: String, firstName: String, lastName: String) async throws -> User {
        let response: AuthResponse = try await apiClient.request(.init(path: "/auth/signup", method: .post))
        try tokenStore.save(token: response.token, refreshToken: response.refreshToken)
        return User(email: email, firstName: firstName, lastName: lastName, phone: "", dateOfBirth: nil, role: .patient, referralCode: "NEWUSER")
    }

    public func logout() async {
        try? tokenStore.clear()
    }

    public func refreshToken() async throws {
        _ = try await apiClient.request(.init(path: "/auth/refresh", method: .post)) as AuthResponse
    }

    public func currentUser() async throws -> User {
        try await apiClient.request(.init(path: "/auth/profile", method: .get))
    }
}

public final class TokenStore {
    private let storage: SecureStorage
    private let tokenKey = "auth.token"
    private let refreshKey = "auth.refresh"

    public init(storage: SecureStorage) {
        self.storage = storage
    }

    public func save(token: String, refreshToken: String) throws {
        try storage.set(Data(token.utf8), for: tokenKey)
        try storage.set(Data(refreshToken.utf8), for: refreshKey)
    }

    public func loadToken() throws -> String? {
        guard let data = try storage.get(tokenKey) else { return nil }
        return String(decoding: data, as: UTF8.self)
    }

    public func clear() throws {
        try storage.delete(tokenKey)
        try storage.delete(refreshKey)
    }
}
