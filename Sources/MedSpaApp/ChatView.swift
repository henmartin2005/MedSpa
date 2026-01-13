import SwiftUI
import Core
import Chat

final class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var newMessage = ""

    private let repository: ChatRepository

    init(repository: ChatRepository) {
        self.repository = repository
    }

    @MainActor
    func load() async {
        do {
            messages = try await repository.messages()
        } catch {
            // TODO: error UI
        }
    }

    @MainActor
    func send() async {
        guard !newMessage.isEmpty else { return }
        let content = newMessage
        newMessage = ""
        do {
            try await repository.send(message: content)
            messages.append(ChatMessage(sender: "Me", body: content, sentAt: Date(), status: .sent))
        } catch {
            // TODO: error UI
        }
    }
}

struct ChatView: View {
    @StateObject private var viewModel: ChatViewModel

    init(container: AppContainer) {
        _viewModel = StateObject(wrappedValue: ChatViewModel(repository: container.chatRepository))
    }

    var body: some View {
        NavigationStack {
            VStack {
                List(viewModel.messages) { message in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(message.sender)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(message.body)
                    }
                }

                HStack {
                    TextField("Message", text: $viewModel.newMessage)
                        .textFieldStyle(.roundedBorder)
                    Button("Send") {
                        Task { await viewModel.send() }
                    }
                }
                .padding()
            }
            .navigationTitle("Messages")
        }
        .task { await viewModel.load() }
    }
}
