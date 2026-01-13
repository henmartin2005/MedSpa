import Foundation

public struct User: Identifiable, Codable, Equatable {
    public let id: UUID
    public var email: String
    public var firstName: String
    public var lastName: String
    public var phone: String
    public var dateOfBirth: Date?
    public var role: UserRole
    public var referralCode: String

    public init(id: UUID = UUID(), email: String, firstName: String, lastName: String, phone: String, dateOfBirth: Date? = nil, role: UserRole = .patient, referralCode: String = "") {
        self.id = id
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.phone = phone
        self.dateOfBirth = dateOfBirth
        self.role = role
        self.referralCode = referralCode
    }
}

public enum UserRole: String, Codable {
    case patient
    case staff
}

public struct Consent: Identifiable, Codable, Equatable {
    public let id: UUID
    public var title: String
    public var accepted: Bool

    public init(id: UUID = UUID(), title: String, accepted: Bool) {
        self.id = id
        self.title = title
        self.accepted = accepted
    }
}

public struct Service: Identifiable, Codable, Equatable {
    public let id: UUID
    public var name: String
    public var category: ServiceCategory
    public var durationMinutes: Int
    public var priceFrom: Decimal
    public var notes: String
    public var depositType: DepositType

    public init(id: UUID = UUID(), name: String, category: ServiceCategory, durationMinutes: Int, priceFrom: Decimal, notes: String, depositType: DepositType) {
        self.id = id
        self.name = name
        self.category = category
        self.durationMinutes = durationMinutes
        self.priceFrom = priceFrom
        self.notes = notes
        self.depositType = depositType
    }
}

public enum ServiceCategory: String, Codable {
    case toxina
    case fillers
    case laser
    case facial
    case body
}

public enum DepositType: Codable, Equatable {
    case percentage(Int)
    case fixed(Decimal)
}

public struct Provider: Identifiable, Codable, Equatable {
    public let id: UUID
    public var name: String
    public var title: String

    public init(id: UUID = UUID(), name: String, title: String) {
        self.id = id
        self.name = name
        self.title = title
    }
}

public struct ClinicLocation: Identifiable, Codable, Equatable {
    public let id: UUID
    public var name: String
    public var address: String

    public init(id: UUID = UUID(), name: String, address: String) {
        self.id = id
        self.name = name
        self.address = address
    }
}

public struct Appointment: Identifiable, Codable, Equatable {
    public let id: UUID
    public var service: Service
    public var provider: Provider?
    public var location: ClinicLocation?
    public var scheduledAt: Date
    public var status: AppointmentStatus

    public init(id: UUID = UUID(), service: Service, provider: Provider?, location: ClinicLocation?, scheduledAt: Date, status: AppointmentStatus) {
        self.id = id
        self.service = service
        self.provider = provider
        self.location = location
        self.scheduledAt = scheduledAt
        self.status = status
    }
}

public enum AppointmentStatus: String, Codable {
    case upcoming
    case completed
    case cancelled
}

public struct PaymentMethod: Identifiable, Codable, Equatable {
    public let id: UUID
    public var brand: String
    public var last4: String

    public init(id: UUID = UUID(), brand: String, last4: String) {
        self.id = id
        self.brand = brand
        self.last4 = last4
    }
}

public struct PaymentTransaction: Identifiable, Codable, Equatable {
    public let id: UUID
    public var amount: Decimal
    public var date: Date
    public var description: String

    public init(id: UUID = UUID(), amount: Decimal, date: Date, description: String) {
        self.id = id
        self.amount = amount
        self.date = date
        self.description = description
    }
}

public struct MembershipPlan: Identifiable, Codable, Equatable {
    public let id: UUID
    public var name: String
    public var priceMonthly: Decimal
    public var benefits: [String]

    public init(id: UUID = UUID(), name: String, priceMonthly: Decimal, benefits: [String]) {
        self.id = id
        self.name = name
        self.priceMonthly = priceMonthly
        self.benefits = benefits
    }
}

public struct MembershipStatus: Codable, Equatable {
    public var plan: MembershipPlan
    public var nextBillingDate: Date
    public var credits: Int
}

public struct NotificationItem: Identifiable, Codable, Equatable {
    public let id: UUID
    public var title: String
    public var body: String
    public var date: Date
    public var read: Bool
}

public struct ChatMessage: Identifiable, Codable, Equatable {
    public let id: UUID
    public var sender: String
    public var body: String
    public var sentAt: Date
    public var status: MessageStatus
    public var attachmentURL: URL?

    public init(id: UUID = UUID(), sender: String, body: String, sentAt: Date, status: MessageStatus, attachmentURL: URL? = nil) {
        self.id = id
        self.sender = sender
        self.body = body
        self.sentAt = sentAt
        self.status = status
        self.attachmentURL = attachmentURL
    }
}

public enum MessageStatus: String, Codable {
    case sent
    case delivered
    case read
}

public struct ReferralStatus: Codable, Equatable {
    public var code: String
    public var creditsEarned: Int
    public var referredCount: Int
}

public struct BeforeAfterPhoto: Identifiable, Codable, Equatable {
    public let id: UUID
    public var serviceName: String
    public var date: Date
    public var imageName: String
}
