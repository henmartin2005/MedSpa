import SwiftUI
import Core
import Booking
import Memberships
import Notifications

final class HomeViewModel: ObservableObject {
    @Published var nextAppointment: Appointment?
    @Published var membershipStatus: MembershipStatus?
    @Published var recentNotifications: [NotificationItem] = []
    @Published var timeForTouchUp: String?

    private let bookingRepository: BookingRepository
    private let membershipsRepository: MembershipsRepository
    private let notificationsRepository: NotificationsRepository

    init(bookingRepository: BookingRepository, membershipsRepository: MembershipsRepository, notificationsRepository: NotificationsRepository) {
        self.bookingRepository = bookingRepository
        self.membershipsRepository = membershipsRepository
        self.notificationsRepository = notificationsRepository
    }

    @MainActor
    func load() async {
        do {
            let appointments = try await bookingRepository.appointments()
            nextAppointment = appointments.first
            if let appointment = nextAppointment {
                let days = RebookingRules.nudgeDays(for: appointment.service)
                timeForTouchUp = "Touch-up recommended in \(days) days"
            }
            membershipStatus = try await membershipsRepository.status()
            recentNotifications = try await notificationsRepository.notifications()
        } catch {
            // TODO: surface error UI
        }
    }
}

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel

    init(container: AppContainer) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(bookingRepository: container.bookingRepository, membershipsRepository: container.membershipsRepository, notificationsRepository: container.notificationsRepository))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let appointment = viewModel.nextAppointment {
                        DashboardCard(title: "Next Appointment") {
                            VStack(alignment: .leading) {
                                Text(appointment.service.name)
                                Text(appointment.scheduledAt, style: .date)
                                Text(appointment.scheduledAt, style: .time)
                            }
                        }
                    } else {
                        DashboardCard(title: "Next Appointment") {
                            Text("No upcoming appointments")
                        }
                    }

                    DashboardCard(title: "Book Again") {
                        Text("Repeat your last service in two taps.")
                        Button("Book Again") {}
                            .buttonStyle(.borderedProminent)
                    }

                    if let membership = viewModel.membershipStatus {
                        DashboardCard(title: "Membership") {
                            Text("\(membership.plan.name) Plan")
                            Text("Credits: \(membership.credits)")
                        }
                    }

                    if let touchUp = viewModel.timeForTouchUp {
                        DashboardCard(title: "Recommendation") {
                            Text(touchUp)
                        }
                    }

                    DashboardCard(title: "Recent Messages") {
                        ForEach(viewModel.recentNotifications.prefix(2)) { notification in
                            Text(notification.title)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Home")
        }
        .task { await viewModel.load() }
    }
}

struct DashboardCard<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            content
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}
