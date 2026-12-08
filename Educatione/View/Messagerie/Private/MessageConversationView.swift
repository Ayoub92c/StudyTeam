
import SwiftUI
import UniformTypeIdentifiers

struct MessageConversationView: View {

    let student: Profil

    @State private var textMessage = ""

    @State private var messages: [Message] = [
        Message(
            text: "Bonjour ! Comment vas-tu ?",
            date: .now,
            isSentByMe: false
        ),
        Message(
            text: "Bonjour, je vais bien merci !",
            date: .now,
            isSentByMe: true
        )
    ]

    @StateObject private var actions = MessageAction()
    @StateObject private var files = MessageFileManager()

    var body: some View {

        ZStack {

            Color.background
                .ignoresSafeArea()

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
            allowedContentTypes: [.item],
            allowsMultipleSelection: false,
            onCompletion: handleFileImport
        )
    }

    // MARK: - LISTE DES MESSAGES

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
                            let wasEditing =
                                actions.editingMessage?.id == message.id

                            actions.delete(
                                message,
                                from: &messages
                            )

                            if wasEditing {
                                textMessage = ""
                            }
                        }
                    )
                }
            }
            .padding(.horizontal, 5)
        }
    }

    // MARK: - ENVOI ET MODIFICATION

    private func sendMessage() {

        let text = textMessage.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !text.isEmpty else {
            return
        }

        if let editing = actions.editingMessage {

            if let index = messages.firstIndex(
                where: { $0.id == editing.id }
            ) {
                messages[index].text = text
            }

            actions.cancelEditing()

        } else {

            messages.append(
                Message(
                    text: text,
                    date: .now,
                    isSentByMe: true,
                    replyToText: actions.replyingTo?.text
                )
            )

            actions.cancelReply()
        }

        textMessage = ""
    }

    // MARK: - IMPORTATION DES FICHIERS

    private func handleFileImport(
        _ result: Result<[URL], Error>
    ) {

        if let message = files.message(from: result) {
            messages.append(message)
        }
    }
}

#Preview {
    MessageConversationView(student: students[0])
}
