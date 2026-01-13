import XCTest
import Core
@testable import Booking
import Networking

final class BookingRepositoryTests: XCTestCase {
    func testServicesReturnsMockData() async throws {
        let repo = MockBookingRepository(apiClient: MockAPIClient())
        let services = try await repo.services()
        XCTAssertEqual(services.count, 3)
    }

    func testAppointmentsReturnsMockData() async throws {
        let repo = MockBookingRepository(apiClient: MockAPIClient())
        let appointments = try await repo.appointments()
        XCTAssertEqual(appointments.count, 1)
    }

    func testRebookingRulesToxina() {
        let service = Service(name: "Botox", category: .toxina, durationMinutes: 30, priceFrom: 300, notes: "", depositType: .percentage(20))
        XCTAssertEqual(RebookingRules.nudgeDays(for: service), 90)
    }

    func testRebookingRulesFacial() {
        let service = Service(name: "Facial", category: .facial, durationMinutes: 45, priceFrom: 200, notes: "", depositType: .percentage(20))
        XCTAssertEqual(RebookingRules.nudgeDays(for: service), 30)
    }
}
