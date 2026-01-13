import SwiftUI
import Core
import Auth
import Profile
import Notifications
import BeforeAfter
import Referrals

final class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var consents: [Consent] = []

    private let authRepository: AuthRepository
    private let profileRepository: ProfileRepository

    init(authRepository: AuthRepository, profileRepository: ProfileRepository) {
        self.authRepository = authRepository
        self.profileRepository = profileRepository
    }

    @MainActor
    func load() async {
        do {
            user = try await authRepository.currentUser()
            consents = try await profileRepository.consents()
        } catch {
            // TODO: error UI
        }
    }

    @MainActor
    func logout() async {
        await authRepository.logout()
    }
}

struct ProfileView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject private var viewModel: ProfileViewModel
    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
        _viewModel = StateObject(wrappedValue: ProfileViewModel(authRepository: container.authRepository, profileRepository: container.profileRepository))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Info") {
                    Text(viewModel.user?.firstName ?? "-")
                    Text(viewModel.user?.email ?? "-")
                    Text(viewModel.user?.phone ?? "-")
                }

                Section("Consents") {
                    ForEach(viewModel.consents) { consent in
                        HStack {
                            Text(consent.title)
                            Spacer()
                            Image(systemName: consent.accepted ? "checkmark.circle.fill" : "circle")
                        }
                    }
                }

                Section("Settings") {
                    Toggle("Push Notifications", isOn: .constant(true))
                    NavigationLink("Language", destination: Text("English / Español"))
                    NavigationLink("Privacy", destination: Text("HIPAA-like practices"))
                    NavigationLink("Notifications Center") {
                        NotificationsCenterView(repository: container.notificationsRepository)
                    }
                    NavigationLink("Before & After Gallery") {
                        BeforeAfterGalleryView(repository: container.beforeAfterRepository)
                    }
                    NavigationLink("Referrals") {
                        ReferralsView(repository: container.referralsRepository)
                    }
                }

                Button("Logout", role: .destructive) {
                    Task {
                        await viewModel.logout()
                        appState.authState = .loggedOut
                    }
                }
            }
            .navigationTitle("Profile")
        }
        .task { await viewModel.load() }
    }
}
