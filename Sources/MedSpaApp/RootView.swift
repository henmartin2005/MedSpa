import SwiftUI
import Core

struct RootView: View {
    @EnvironmentObject private var appState: AppState
    private let container = AppContainer()

    var body: some View {
        ZStack {
            if case .loggedIn = appState.authState {
                MainTabView(container: container)
            } else {
                AuthFlowView(container: container)
            }
        }
        .overlay(alignment: .top) {
            if appState.isOffline {
                OfflineBanner()
            }
        }
        .onOpenURL { url in
            appState.deepLink = DeepLinkParser.parse(url: url)
        }
    }
}

struct OfflineBanner: View {
    var body: some View {
        Text("You're offline. Some data may be outdated.")
            .font(.footnote)
            .foregroundStyle(.white)
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .background(Color.red)
            .cornerRadius(8)
            .padding(.top, 8)
    }
}
