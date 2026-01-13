import Foundation

public struct StaffSummary: Identifiable, Codable, Equatable {
    public let id: UUID
    public var name: String
    public var assignedMessages: Int
    public var todaysAppointments: Int

    public init(id: UUID = UUID(), name: String, assignedMessages: Int, todaysAppointments: Int) {
        self.id = id
        self.name = name
        self.assignedMessages = assignedMessages
        self.todaysAppointments = todaysAppointments
    }
}
