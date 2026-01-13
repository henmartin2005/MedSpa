import SwiftUI
import Core
import Payments
import Memberships

final class WalletViewModel: ObservableObject {
    @Published var paymentMethods: [PaymentMethod] = []
    @Published var paymentHistory: [PaymentTransaction] = []
    @Published var membershipStatus: MembershipStatus?
    @Published var membershipPlans: [MembershipPlan] = []

    private let paymentsRepository: PaymentsRepository
    private let membershipsRepository: MembershipsRepository

    init(paymentsRepository: PaymentsRepository, membershipsRepository: MembershipsRepository) {
        self.paymentsRepository = paymentsRepository
        self.membershipsRepository = membershipsRepository
    }

    @MainActor
    func load() async {
        do {
            paymentMethods = try await paymentsRepository.paymentMethods()
            paymentHistory = try await paymentsRepository.paymentHistory()
            membershipStatus = try await membershipsRepository.status()
            membershipPlans = try await membershipsRepository.plans()
        } catch {
            // TODO: error UI
        }
    }
}

struct WalletView: View {
    @StateObject private var viewModel: WalletViewModel

    init(container: AppContainer) {
        _viewModel = StateObject(wrappedValue: WalletViewModel(paymentsRepository: container.paymentsRepository, membershipsRepository: container.membershipsRepository))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let membership = viewModel.membershipStatus {
                        DashboardCard(title: "Membership") {
                            Text("\(membership.plan.name) Plan")
                            Text("Next billing: \(membership.nextBillingDate, style: .date)")
                            Button("Manage") {}
                        }
                    }

                    DashboardCard(title: "Wallet Credits") {
                        Text("Credits: \(viewModel.membershipStatus?.credits ?? 0)")
                        Button("Buy package") {}
                    }

                    DashboardCard(title: "Payment Methods") {
                        ForEach(viewModel.paymentMethods) { method in
                            Text("\(method.brand) •••• \(method.last4)")
                        }
                        Button("Add method") {}
                    }

                    DashboardCard(title: "Payment History") {
                        ForEach(viewModel.paymentHistory) { transaction in
                            Text("\(transaction.description) - $\(transaction.amount)")
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Wallet")
        }
        .task { await viewModel.load() }
    }
}
