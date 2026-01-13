import Combine
import Foundation

public final class AppState: ObservableObject {
    @Published public var authState: AuthState
    @Published public var deepLink: DeepLink?
    @Published public var isOffline: Bool

    public init(authState: AuthState = .loggedOut, deepLink: DeepLink? = nil, isOffline: Bool = false) {
        self.authState = authState
        self.deepLink = deepLink
        self.isOffline = isOffline
    }
}

public enum AuthState: Equatable {
    case loggedOut
    case loggedIn(User)
    case refreshing
}

public enum DeepLink: Equatable {
    case booking
    case appointment(UUID)
    case membership
    case referral
}
