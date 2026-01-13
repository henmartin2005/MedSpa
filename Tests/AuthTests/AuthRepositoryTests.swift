import XCTest
import Core
@testable import Auth
import Networking

final class AuthRepositoryTests: XCTestCase {
    func testLoginStoresToken() async throws {
        let storage = InMemorySecureStorage()
        let tokenStore = TokenStore(storage: storage)
        let repo = MockAuthRepository(apiClient: MockAPIClient(), tokenStore: tokenStore)

        _ = try await repo.login(email: "test@medspa.com", password: "password")
        let token = try tokenStore.loadToken()
        XCTAssertEqual(token, "mock.jwt.token")
    }

    func testSignupReturnsUser() async throws {
        let repo = MockAuthRepository(apiClient: MockAPIClient(), tokenStore: TokenStore(storage: InMemorySecureStorage()))
        let user = try await repo.signup(email: "new@medspa.com", password: "pass", firstName: "New", lastName: "User")
        XCTAssertEqual(user.email, "new@medspa.com")
    }
}

final class InMemorySecureStorage: SecureStorage {
    private var store: [String: Data] = [:]

    func set(_ value: Data, for key: String) throws {
        store[key] = value
    }

    func get(_ key: String) throws -> Data? {
        store[key]
    }

    func delete(_ key: String) throws {
        store[key] = nil
    }
}
