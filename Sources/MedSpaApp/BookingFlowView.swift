import SwiftUI
import Core
import Booking

final class BookingViewModel: ObservableObject {
    @Published var services: [Service] = []
    @Published var appointments: [Appointment] = []
    @Published var selectedService: Service?
    @Published var selectedDate = Date().addingTimeInterval(86_400)
    @Published var selectedProvider: Provider?
    @Published var selectedLocation: ClinicLocation?
    @Published var confirmedAppointment: Appointment?

    private let repository: BookingRepository

    init(repository: BookingRepository) {
        self.repository = repository
    }

    @MainActor
    func load() async {
        do {
            services = try await repository.services()
            appointments = try await repository.appointments()
        } catch {
            // TODO: error UI
        }
    }

    @MainActor
    func confirmBooking() async {
        guard let service = selectedService else { return }
        do {
            confirmedAppointment = try await repository.book(service: service, date: selectedDate, provider: selectedProvider, location: selectedLocation)
        } catch {
            // TODO: error UI
        }
    }
}

struct BookingFlowView: View {
    @StateObject private var viewModel: BookingViewModel

    init(container: AppContainer) {
        _viewModel = StateObject(wrappedValue: BookingViewModel(repository: container.bookingRepository))
    }

    var body: some View {
        NavigationStack {
            List {
                Section("Services") {
                    ForEach(viewModel.services) { service in
                        NavigationLink(value: service) {
                            VStack(alignment: .leading) {
                                Text(service.name)
                                Text("From $\(service.priceFrom)")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                Section("Upcoming") {
                    ForEach(viewModel.appointments) { appointment in
                        NavigationLink {
                            AppointmentDetailView(appointment: appointment)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(appointment.service.name)
                                Text(appointment.scheduledAt, style: .date)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Book")
            .navigationDestination(for: Service.self) { service in
                ServiceDetailView(service: service, viewModel: viewModel)
            }
        }
        .task { await viewModel.load() }
    }
}

struct ServiceDetailView: View {
    let service: Service
    @ObservedObject var viewModel: BookingViewModel

    var body: some View {
        Form {
            Section("Service") {
                Text(service.name)
                Text(service.notes)
            }
            Section("Provider") {
                Picker("Provider", selection: $viewModel.selectedProvider) {
                    Text("No preference").tag(Provider?.none)
                    Text("Dr. Chen").tag(Provider?.some(Provider(name: "Dr. Chen", title: "MD")))
                    Text("Nurse Ava").tag(Provider?.some(Provider(name: "Ava", title: "RN")))
                }
            }
            Section("Date & Time") {
                DatePicker("Select", selection: $viewModel.selectedDate, displayedComponents: [.date, .hourAndMinute])
            }
            Section("Location") {
                Picker("Clinic", selection: $viewModel.selectedLocation) {
                    Text("Wynwood").tag(ClinicLocation?.some(ClinicLocation(name: "Wynwood", address: "123 NW 2nd Ave")))
                    Text("Brickell").tag(ClinicLocation?.some(ClinicLocation(name: "Brickell", address: "200 SE 5th St")))
                }
            }
            NavigationLink("Continue", destination: BookingSummaryView(service: service, viewModel: viewModel))
        }
        .navigationTitle(service.name)
        .onAppear { viewModel.selectedService = service }
    }
}

struct BookingSummaryView: View {
    let service: Service
    @ObservedObject var viewModel: BookingViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Summary")
                .font(.title2)
                .bold()
            Text("Service: \(service.name)")
            Text("Deposit: \(depositText(for: service.depositType))")
            Text("Cancel policy: <24h fee, <2h no-show fee")
            Button("Confirm") {
                Task { await viewModel.confirmBooking() }
            }
            .buttonStyle(.borderedProminent)
            if let confirmed = viewModel.confirmedAppointment {
                NavigationLink("View confirmation", destination: BookingConfirmationView(appointment: confirmed))
            }
            Spacer()
        }
        .padding()
    }

    private func depositText(for deposit: DepositType) -> String {
        switch deposit {
        case .percentage(let percent):
            return "\(percent)%"
        case .fixed(let amount):
            return "$\(amount)"
        }
    }
}

struct BookingConfirmationView: View {
    let appointment: Appointment

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 48))
                .foregroundStyle(.green)
            Text("Booking confirmed")
                .font(.title2)
            Text(appointment.service.name)
            Text(appointment.scheduledAt, style: .date)
            Text(appointment.scheduledAt, style: .time)
        }
        .padding()
    }
}

struct AppointmentDetailView: View {
    let appointment: Appointment

    var body: some View {
        Form {
            Section("Service") {
                Text(appointment.service.name)
                Text(appointment.scheduledAt, style: .date)
            }
            Section("Actions") {
                Button("Reschedule") {}
                Button("Cancel") {}
                    .foregroundStyle(.red)
            }
        }
        .navigationTitle("Appointment")
    }
}
