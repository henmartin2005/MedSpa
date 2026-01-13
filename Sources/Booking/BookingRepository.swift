import Foundation
import Core
import Networking

public protocol BookingRepository {
    func services() async throws -> [Service]
    func appointments() async throws -> [Appointment]
    func book(service: Service, date: Date, provider: Provider?, location: ClinicLocation?) async throws -> Appointment
}

public final class MockBookingRepository: BookingRepository {
    private let apiClient: APIClient

    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    public func services() async throws -> [Service] {
        try await apiClient.request(.init(path: "/services", method: .get))
    }

    public func appointments() async throws -> [Appointment] {
        try await apiClient.request(.init(path: "/appointments", method: .get))
    }

    public func book(service: Service, date: Date, provider: Provider?, location: ClinicLocation?) async throws -> Appointment {
        let appointment = Appointment(service: service, provider: provider, location: location, scheduledAt: date, status: .upcoming)
        return appointment
    }
}

public struct RebookingRules {
    public static func nudgeDays(for service: Service) -> Int {
        switch service.category {
        case .toxina:
            return 90
        case .laser:
            return 180
        case .facial:
            return 30
        case .fillers, .body:
            return 120
        }
    }
}
