
import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct MessageConversationView: View {

    let student: Profil

    @Environment(\.modelContext) private var modelContext

    @Query private var messages: [Message]

    @State private var textMessage = ""
    @State private var saveError: String?

    @StateObject private var actions = MessageAction()
    @StateObject private var files = MessageFileManager()

    init(student: Profil) {
        self.student = student

        let id = "\(student.firstName)_\(student.lastName)"

        _messages = Query(
            filter: #Predicate<Message> {
                $0.conversationID == id
            },
            sort: \Message.date,
            order: .forward
        )
    }

    private var conversationID: String {
        "\(student.firstName)_\(student.lastName)"
    }

    var body: some View {

        ZStack {

            Color.background.ignoresSafeArea()

            VStack(spacing: 15) {

                ConversationHeader(student: student)

                messageList

                MessageComposer(
                    textMessage: $textMessage,
                    replyingTo: actions.replyingTo,
                    editingMessage: actions.editingMessage,
                    onSend: sendMessage,
                    onAttach: {
                        files.showFileImporter = true
                    },
                    onCancelReply: {
                        actions.cancelReply()
                    },
                    onCancelEdit: {
                        actions.cancelEditing()
                        textMessage = ""
                    }
                )
            }
            .padding()
        }

        .fileImporter(
            isPresented: $files.showFileImporter,
            allowedContentTypes: [.image, .pdf],
            allowsMultipleSelection: false
        ) { result in

            Task {
                await handleFileImport(result)
            }
        }

        .alert(
            "Erreur d'enregistrement",
            isPresented: Binding(
                get: { saveError != nil },
                set: {
                    if !$0 {
                        saveError = nil
                    }
                }
            )
        ) {

            Button("OK") {
                saveError = nil
            }

        } message: {

            Text(saveError ?? "")
        }
    }

    // MARK: - Liste des messages

    private var messageList: some View {

        ScrollView {

            LazyVStack(spacing: 12) {

                ForEach(messages) { message in

                    MessageRow(
                        message: message,

                        onReply: {
                            actions.reply(to: message)
                            textMessage = ""
                        },

                        onEdit: {
                            actions.startEditing(message)
                            textMessage = message.text
                        },

                        onDelete: {
                            deleteMessage(message)
                        }
                    )
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 5)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Envoi et modification

    private func sendMessage() {

        let text = textMessage.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !text.isEmpty else {
            return
        }

        if let editing = actions.editingMessage {

            editing.text = text
            editing.isEdited = true

            saveChanges {
                actions.cancelEditing()
                textMessage = ""
            }

        } else {

            let newMessage = Message(
                conversationID: conversationID,
                text: text,
                date: .now,
                isSentByMe: true,
                replyToID: actions.replyingTo?.id,
                replyToText: actions.replyingTo?.text
            )

            modelContext.insert(newMessage)

            saveChanges {
                actions.cancelReply()
                textMessage = ""
            }
        }
    }

    // MARK: - Suppression

    private func deleteMessage(_ message: Message) {

        message.text = "Ce message a été supprimé"
        message.replyToText = nil
        message.replyToID = nil
        message.imageData = nil
        message.imageName = nil
        message.isDeleted = true

        saveChanges {

            if actions.editingMessage?.id == message.id {
                actions.cancelEditing()
                textMessage = ""
            }

            if actions.replyingTo?.id == message.id {
                actions.cancelReply()
            }
        }
    }

    // MARK: - Importation PDF et photo

    @MainActor
    private func handleFileImport(
        _ result: Result<[URL], Error>
    ) async {

        do {

            let file = try await files.readFile(from: result)

            let newMessage = Message(
                conversationID: conversationID,
                text: "",
                date: .now,
                isSentByMe: true,
                imageData: file.data,
                imageName: file.name
            )

            modelContext.insert(newMessage)

            saveChanges {
                print("Fichier envoyé : \(file.name)")
            }

        } catch {

            saveError = error.localizedDescription
        }
    }

    // MARK: - Sauvegarde SwiftData

    private func saveChanges(
        completion: (() -> Void)? = nil
    ) {

        do {

            try modelContext.save()
            completion?()

        } catch {

            print(
                "Erreur SwiftData : \(error.localizedDescription)"
            )

            saveError = error.localizedDescription
        }
    }
}

#Preview {
    MessageConversationView(student: students[0])
}
