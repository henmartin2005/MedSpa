import Foundation
import Core

public final class MockStore {
    public init() {}

    public func response<T: Decodable>(for endpoint: Endpoint) throws -> T {
        switch endpoint.path {
        case "/auth/login":
            return try decode(AuthResponse.mock) as T
        case "/auth/profile":
            return try decode(User.mock) as T
        case "/services":
            return try decode([Service].mock) as T
        case "/appointments":
            return try decode([Appointment].mock) as T
        case "/membership/status":
            return try decode(MembershipStatus.mock) as T
        case "/payments/methods":
            return try decode([PaymentMethod].mock) as T
        case "/payments/history":
            return try decode([PaymentTransaction].mock) as T
        case "/notifications":
            return try decode([NotificationItem].mock) as T
        case "/chat/messages":
            return try decode([ChatMessage].mock) as T
        case "/referrals":
            return try decode(ReferralStatus.mock) as T
        case "/beforeafter":
            return try decode([BeforeAfterPhoto].mock) as T
        default:
            return try decode(EmptyResponse()) as T
        }
    }

    private func decode<T: Decodable>(_ value: T) throws -> T {
        value
    }
}

public struct AuthResponse: Codable, Equatable {
    public let token: String
    public let refreshToken: String
}

extension AuthResponse {
    static let mock = AuthResponse(token: "mock.jwt.token", refreshToken: "mock.refresh.token")
}

extension User {
    static let mock = User(email: "mia.patient@medspa.com", firstName: "Mia", lastName: "Lopez", phone: "305-555-0912", dateOfBirth: nil, role: .patient, referralCode: "MIA305")
}

extension Array where Element == Service {
    static let mock: [Service] = [
        Service(name: "Botox", category: .toxina, durationMinutes: 30, priceFrom: 320, notes: "Natural look, quick recovery", depositType: .percentage(20)),
        Service(name: "Laser Rejuvenation", category: .laser, durationMinutes: 45, priceFrom: 450, notes: "Smooth skin, 3-5 days glow", depositType: .percentage(20)),
        Service(name: "Hydrafacial", category: .facial, durationMinutes: 60, priceFrom: 220, notes: "Hydration boost", depositType: .fixed(50))
    ]
}

extension Array where Element == Appointment {
    static let mock: [Appointment] = [
        Appointment(service: .mock[0], provider: Provider(name: "Dr. Chen", title: "MD"), location: ClinicLocation(name: "Wynwood", address: "123 NW 2nd Ave"), scheduledAt: Date().addingTimeInterval(86_400), status: .upcoming)
    ]
}

extension MembershipStatus {
    static let mock = MembershipStatus(plan: .mock[1], nextBillingDate: Date().addingTimeInterval(2_592_000), credits: 3)
}

extension Array where Element == MembershipPlan {
    static let mock: [MembershipPlan] = [
        MembershipPlan(name: "Basic", priceMonthly: 99, benefits: ["5% off services", "Birthday perk"]),
        MembershipPlan(name: "Plus", priceMonthly: 169, benefits: ["10% off services", "Priority booking", "1 credit/month"]),
        MembershipPlan(name: "VIP", priceMonthly: 249, benefits: ["15% off services", "2 credits/month", "Exclusive events"])
    ]
}

extension Array where Element == PaymentMethod {
    static let mock: [PaymentMethod] = [
        PaymentMethod(brand: "Visa", last4: "4242"),
        PaymentMethod(brand: "Amex", last4: "0005")
    ]
}

extension Array where Element == PaymentTransaction {
    static let mock: [PaymentTransaction] = [
        PaymentTransaction(amount: 75, date: Date().addingTimeInterval(-86_400 * 3), description: "Deposit - Hydrafacial"),
        PaymentTransaction(amount: 169, date: Date().addingTimeInterval(-86_400 * 30), description: "Membership renewal")
    ]
}

extension Array where Element == NotificationItem {
    static let mock: [NotificationItem] = [
        NotificationItem(id: UUID(), title: "Appointment Reminder", body: "Your Hydrafacial is tomorrow at 10:00 AM.", date: Date().addingTimeInterval(-3_600), read: false),
        NotificationItem(id: UUID(), title: "Time for Touch-up", body: "It's been 90 days since your Botox.", date: Date().addingTimeInterval(-86_400 * 2), read: true)
    ]
}

extension Array where Element == ChatMessage {
    static let mock: [ChatMessage] = [
        ChatMessage(sender: "Clinic", body: "Hi Mia! How are you feeling after treatment?", sentAt: Date().addingTimeInterval(-3_600), status: .read),
        ChatMessage(sender: "Mia", body: "Feeling great, thanks!", sentAt: Date().addingTimeInterval(-3_500), status: .read)
    ]
}

extension ReferralStatus {
    static let mock = ReferralStatus(code: "MIA305", creditsEarned: 2, referredCount: 4)
}

extension Array where Element == BeforeAfterPhoto {
    static let mock: [BeforeAfterPhoto] = [
        BeforeAfterPhoto(serviceName: "Botox", date: Date().addingTimeInterval(-86_400 * 120), imageName: "before_after_placeholder"),
        BeforeAfterPhoto(serviceName: "Hydrafacial", date: Date().addingTimeInterval(-86_400 * 20), imageName: "before_after_placeholder")
    ]
}
