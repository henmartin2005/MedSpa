import Foundation
import Core
import Networking

public protocol PaymentsRepository {
    func paymentMethods() async throws -> [PaymentMethod]
    func paymentHistory() async throws -> [PaymentTransaction]
}

public final class MockPaymentsRepository: PaymentsRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func paymentMethods() async throws -> [PaymentMethod] {
        try await apiClient.request(.init(path: "/payments/methods", method: .get))
    }

    public func paymentHistory() async throws -> [PaymentTransaction] {
        try await apiClient.request(.init(path: "/payments/history", method: .get))
    }
}
