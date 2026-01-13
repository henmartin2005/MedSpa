import SwiftUI
import Core

struct MainTabView: View {
    @EnvironmentObject private var appState: AppState
    let container: AppContainer

    var body: some View {
        TabView {
            HomeView(container: container)
                .tabItem { Label("Home", systemImage: "house") }
            BookingFlowView(container: container)
                .tabItem { Label("Book", systemImage: "calendar") }
            WalletView(container: container)
                .tabItem { Label("Wallet", systemImage: "creditcard") }
            ChatView(container: container)
                .tabItem { Label("Messages", systemImage: "message") }
            ProfileView(container: container)
                .tabItem { Label("Profile", systemImage: "person") }
        }
        .onChange(of: appState.deepLink) { deepLink in
            guard let deepLink else { return }
            switch deepLink {
            case .booking:
                // Tab index 1
                break
            case .appointment:
                break
            case .membership:
                break
            case .referral:
                break
            }
            appState.deepLink = nil
        }
    }
}
