import SwiftUI
import Core

@main
struct MedSpaApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var networkMonitor = NetworkMonitor()
    @Environment(\.scenePhase) private var scenePhase
    @State private var isPrivacyActive = false

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .environmentObject(networkMonitor)
                .blur(radius: isPrivacyActive ? 20 : 0)
                .overlay {
                    if isPrivacyActive {
                        Color.black.opacity(0.6)
                            .ignoresSafeArea()
                            .overlay(Text("Privacy Protected").foregroundStyle(.white))
                    }
                }
                .onAppear { networkMonitor.start() }
                .onChange(of: networkMonitor.isConnected) { isConnected in
                    appState.isOffline = !isConnected
                }
        }
        .onChange(of: scenePhase) { phase in
            if phase == .background {
                isPrivacyActive = true
            } else if phase == .active {
                isPrivacyActive = false
            }
        }
    }
}
