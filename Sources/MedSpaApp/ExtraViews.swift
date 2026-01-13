import SwiftUI
import Core
import Notifications
import BeforeAfter
import Referrals

final class NotificationsCenterViewModel: ObservableObject {
    @Published var notifications: [NotificationItem] = []
    private let repository: NotificationsRepository

    init(repository: NotificationsRepository) {
        self.repository = repository
    }

    @MainActor
    func load() async {
        do {
            notifications = try await repository.notifications()
        } catch {
            // TODO: error UI
        }
    }
}

struct NotificationsCenterView: View {
    @StateObject private var viewModel: NotificationsCenterViewModel

    init(repository: NotificationsRepository) {
        _viewModel = StateObject(wrappedValue: NotificationsCenterViewModel(repository: repository))
    }

    var body: some View {
        List(viewModel.notifications) { item in
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                Text(item.body)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Notifications")
        .task { await viewModel.load() }
    }
}

final class BeforeAfterViewModel: ObservableObject {
    @Published var photos: [BeforeAfterPhoto] = []
    private let repository: BeforeAfterRepository

    init(repository: BeforeAfterRepository) {
        self.repository = repository
    }

    @MainActor
    func load() async {
        do {
            photos = try await repository.gallery()
        } catch {
            // TODO: error UI
        }
    }
}

struct BeforeAfterGalleryView: View {
    @StateObject private var viewModel: BeforeAfterViewModel

    init(repository: BeforeAfterRepository) {
        _viewModel = StateObject(wrappedValue: BeforeAfterViewModel(repository: repository))
    }

    var body: some View {
        List(viewModel.photos) { photo in
            VStack(alignment: .leading) {
                Text(photo.serviceName)
                Text(photo.date, style: .date)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Before & After")
        .task { await viewModel.load() }
    }
}

final class ReferralsViewModel: ObservableObject {
    @Published var status: ReferralStatus?
    private let repository: ReferralsRepository

    init(repository: ReferralsRepository) {
        self.repository = repository
    }

    @MainActor
    func load() async {
        do {
            status = try await repository.status()
        } catch {
            // TODO: error UI
        }
    }
}

struct ReferralsView: View {
    @StateObject private var viewModel: ReferralsViewModel

    init(repository: ReferralsRepository) {
        _viewModel = StateObject(wrappedValue: ReferralsViewModel(repository: repository))
    }

    var body: some View {
        VStack(spacing: 16) {
            if let status = viewModel.status {
                Text("Your code: \(status.code)")
                    .font(.title2)
                Text("Credits earned: \(status.creditsEarned)")
                Text("Referrals: \(status.referredCount)")
                Button("Share") {}
                    .buttonStyle(.borderedProminent)
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Referrals")
        .task { await viewModel.load() }
    }
}
