import SwiftUI
import Core
import Auth

final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var errorMessage: String?
    @Published var isLoading = false

    private let repository: AuthRepository
    private let appState: AppState

    init(repository: AuthRepository, appState: AppState) {
        self.repository = repository
        self.appState = appState
    }

    @MainActor
    func login() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let user = try await repository.login(email: email, password: password)
            appState.authState = .loggedIn(user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    @MainActor
    func signup() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let user = try await repository.signup(email: email, password: password, firstName: firstName, lastName: lastName)
            appState.authState = .loggedIn(user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

struct AuthFlowView: View {
    @EnvironmentObject private var appState: AppState
    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
    }

    var body: some View {
        NavigationStack {
            OnboardingView()
                .navigationDestination(for: AuthRoute.self) { route in
                    switch route {
                    case .login:
                        LoginView(viewModel: AuthViewModel(repository: container.authRepository, appState: appState))
                    case .signup:
                        SignupView(viewModel: AuthViewModel(repository: container.authRepository, appState: appState))
                    case .forgot:
                        ForgotPasswordView()
                    case .consents:
                        ConsentsView()
                    }
                }
        }
    }
}

enum AuthRoute: Hashable {
    case login
    case signup
    case forgot
    case consents
}

struct OnboardingView: View {
    @State private var selection = 0

    var body: some View {
        VStack(spacing: 24) {
            TabView(selection: $selection) {
                OnboardingCard(title: "Welcome to MedSpa", subtitle: "Personalized care and glow-up tracking.")
                    .tag(0)
                OnboardingCard(title: "Book in seconds", subtitle: "Rebook favorites with two taps.")
                    .tag(1)
                OnboardingCard(title: "Stay connected", subtitle: "Chat securely with your clinic.")
                    .tag(2)
            }
            .tabViewStyle(.page)

            HStack(spacing: 16) {
                NavigationLink("Login", value: AuthRoute.login)
                    .buttonStyle(.borderedProminent)
                NavigationLink("Sign Up", value: AuthRoute.signup)
                    .buttonStyle(.bordered)
            }
        }
        .padding()
        .navigationTitle("MedSpa")
    }
}

struct OnboardingCard: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "sparkles")
                .font(.system(size: 48))
            Text(title)
                .font(.title)
                .bold()
            Text(subtitle)
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

struct LoginView: View {
    @StateObject var viewModel: AuthViewModel

    var body: some View {
        Form {
            Section(header: Text("Account")) {
                TextField("Email", text: $viewModel.email)
                    .textInputAutocapitalization(.never)
                SecureField("Password", text: $viewModel.password)
            }
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage).foregroundStyle(.red)
            }
            Button("Login") {
                Task { await viewModel.login() }
            }
            .disabled(viewModel.isLoading)

            NavigationLink("Forgot password?", value: AuthRoute.forgot)
        }
        .navigationTitle("Login")
    }
}

struct SignupView: View {
    @StateObject var viewModel: AuthViewModel

    var body: some View {
        Form {
            Section(header: Text("Profile")) {
                TextField("First Name", text: $viewModel.firstName)
                TextField("Last Name", text: $viewModel.lastName)
                TextField("Email", text: $viewModel.email)
                    .textInputAutocapitalization(.never)
                SecureField("Password", text: $viewModel.password)
            }
            Button("Create account") {
                Task { await viewModel.signup() }
            }
            .disabled(viewModel.isLoading)

            NavigationLink("Consents & Terms", value: AuthRoute.consents)
        }
        .navigationTitle("Sign Up")
    }
}

struct ForgotPasswordView: View {
    @State private var email = ""

    var body: some View {
        Form {
            TextField("Email", text: $email)
                .textInputAutocapitalization(.never)
            Button("Send reset link") {}
        }
        .navigationTitle("Reset Password")
    }
}

struct ConsentsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Consents & Terms")
                    .font(.title2)
                    .bold()
                Text("Please review and accept the treatment and photo consents. Privacy policy applies.")
                Toggle("Treatment consent", isOn: .constant(true))
                Toggle("Photo consent", isOn: .constant(false))
                Button("Agree & Continue") {}
                    .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}
