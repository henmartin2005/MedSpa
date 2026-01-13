import Auth
import Booking
import Core
import Memberships
import Networking
import Notifications
import Payments
import Profile
import Referrals
import BeforeAfter
import Chat

final class AppContainer {
    let apiClient: APIClient
    let authRepository: AuthRepository
    let bookingRepository: BookingRepository
    let paymentsRepository: PaymentsRepository
    let membershipsRepository: MembershipsRepository
    let notificationsRepository: NotificationsRepository
    let profileRepository: ProfileRepository
    let referralsRepository: ReferralsRepository
    let beforeAfterRepository: BeforeAfterRepository
    let chatRepository: ChatRepository

    init() {
        let apiClient = MockAPIClient()
        self.apiClient = apiClient
        authRepository = MockAuthRepository(apiClient: apiClient, tokenStore: TokenStore(storage: KeychainStorage()))
        bookingRepository = MockBookingRepository(apiClient: apiClient)
        paymentsRepository = MockPaymentsRepository(apiClient: apiClient)
        membershipsRepository = MockMembershipsRepository(apiClient: apiClient)
        notificationsRepository = MockNotificationsRepository(apiClient: apiClient)
        profileRepository = MockProfileRepository(apiClient: apiClient)
        referralsRepository = MockReferralsRepository(apiClient: apiClient)
        beforeAfterRepository = MockBeforeAfterRepository(apiClient: apiClient)
        chatRepository = MockChatRepository(apiClient: apiClient)
    }
}
