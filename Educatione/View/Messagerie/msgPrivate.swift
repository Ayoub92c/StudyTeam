import SwiftUI
import UniformTypeIdentifiers

struct msgPrivate: View {

    var student: Profil

    @State private var textMessage = ""
    @State private var selectedFile: URL?
    @State private var showFileImporter = false

    // Réponse et modification
    @State private var replyingTo: Message?
    @State private var editingMessage: Message?

    // Messages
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

    var body: some View {

        ZStack {

            Color.background
                .ignoresSafeArea()

            VStack(spacing: 15) {

                // PROFIL
                HStack(spacing: 12) {

                    Image(student.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 65, height: 65)
                        .clipShape(Circle())

                    VStack(alignment: .leading) {
                        Text("\(student.firstName) \(student.lastName)")
                            .font(.title2)
                            .bold()
                    }

                    Spacer()

                    Text(student.role.name)
                        .font(.title3)
                }
                .padding()
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 35))

                // DATE
                Text("Aujourd'hui")
                    .font(.system(size: 15))
                    .padding(.horizontal, 25)
                    .padding(.vertical, 8)
                    .background(.white)
                    .clipShape(Capsule())

                // MESSAGES
                ScrollView {

                    VStack(spacing: 12) {

                        ForEach(messages) { message in

                            HStack {

                                if message.isSentByMe {
                                    Spacer()
                                }

                                VStack(
                                    alignment: message.isSentByMe ? .trailing : .leading,
                                    spacing: 5
                                ) {

                                    // MESSAGE AUQUEL ON RÉPOND
                                    if let reply = message.replyToText {

                                        Text(reply)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                            .padding(8)
                                            .background(Color.gray.opacity(0.15))
                                            .clipShape(
                                                RoundedRectangle(cornerRadius: 10)
                                            )
                                    }

                                    // TEXTE DU MESSAGE
                                    Text(message.text)
                                        .padding(12)
                                        .foregroundStyle(
                                            message.isSentByMe ? .white : .black
                                        )
                                        .background(
                                            message.isSentByMe
                                            ? Color.blue
                                            : Color(.systemGray5)
                                        )
                                        .clipShape(
                                            RoundedRectangle(cornerRadius: 18)
                                        )
                                        .onTapGesture(count: 2) {

                                            if message.isSentByMe {
                                                editingMessage = message
                                                textMessage = message.text
                                                replyingTo = nil
                                            }
                                        }
                                        .contextMenu {

                                            // RÉPONDRE
                                            Button {
                                                replyingTo = message
                                                editingMessage = nil
                                                textMessage = ""
                                            } label: {
                                                Label(
                                                    "Répondre",
                                                    systemImage: "arrowshape.turn.up.left"
                                                )
                                            }

                                            // MODIFIER
                                            if message.isSentByMe {

                                                Button {
                                                    editingMessage = message
                                                    textMessage = message.text
                                                    replyingTo = nil
                                                } label: {
                                                    Label(
                                                        "Modifier",
                                                        systemImage: "pencil"
                                                    )
                                                }
                                            }

                                            // SUPPRIMER
                                            if message.isSentByMe {

                                                Button(role: .destructive) {

                                                    messages.removeAll {
                                                        $0.id == message.id
                                                    }

                                                    if editingMessage?.id == message.id {
                                                        editingMessage = nil
                                                        textMessage = ""
                                                    }

                                                } label: {
                                                    Label(
                                                        "Supprimer",
                                                        systemImage: "trash"
                                                    )
                                                }
                                            }
                                        }

                                    // HEURE
                                    Text(
                                        message.date.formatted(
                                            date: .omitted,
                                            time: .shortened
                                        )
                                    )
                                    .font(.caption2)
                                    .foregroundStyle(.gray)
                                }

                                if !message.isSentByMe {
                                    Spacer()
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 5)
                }

                // BARRE DE MESSAGE
                VStack(spacing: 8) {

                    // APERÇU DE RÉPONSE
                    if let replyingTo {

                        HStack {

                            VStack(alignment: .leading, spacing: 4) {

                                Text("Réponse à")
                                    .font(.caption)
                                    .foregroundStyle(.blue)

                                Text(replyingTo.text)
                                    .font(.caption)
                                    .lineLimit(1)
                            }

                            Spacer()

                            Button {
                                self.replyingTo = nil
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(.gray)
                            }
                        }
                        .padding(10)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // APERÇU DE MODIFICATION
                    if editingMessage != nil {

                        HStack {

                            Text("Modification du message")
                                .font(.caption)
                                .foregroundStyle(.blue)

                            Spacer()

                            Button {
                                editingMessage = nil
                                textMessage = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(.gray)
                            }
                        }
                        .padding(10)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // CHAMP DE SAISIE
                    HStack(spacing: 12) {

                        // FICHIER
                        Button {
                            showFileImporter = true
                        } label: {
                            Image(systemName: "plus")
                                .font(.title2)
                                .foregroundStyle(.black)
                        }

                        // TEXTE
                        TextField(
                            "Message...",
                            text: $textMessage,
                            axis: .vertical
                        )
                        .lineLimit(1...4)

                        // ENVOYER
                        Button(action: envoyerMessage) {

                            Image(
                                systemName: editingMessage == nil
                                ? "paperplane.fill"
                                : "checkmark"
                            )
                            .font(.title2)
                            .foregroundStyle(.blue)
                        }
                        .disabled(
                            textMessage.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ).isEmpty
                        )
                    }
                    .padding()
                    .background(.white)
                    .clipShape(Capsule())
                }
            }
            .padding()
        }

        // import fichier
        .fileImporter(
            isPresented: $showFileImporter,
            allowedContentTypes: [.item],
            allowsMultipleSelection: false
        ) { result in

            switch result {

            case .success(let urls):

                guard let fichier = urls.first else { return }

                selectedFile = fichier
                envoyerFichier()

            case .failure(let error):

                print("Erreur fichier : \(error.localizedDescription)")
            }
        }
    }

    // ENVOYER OU MODIFIER UN MESSAGE
    private func envoyerMessage() {

        let texte = textMessage.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !texte.isEmpty else { return }

        // edit msg
        
        if let editingMessage {

            if let index = messages.firstIndex(where: {
                $0.id == editingMessage.id
            }) {

                messages[index].text = texte
            }

            self.editingMessage = nil
        }

        // NOUVEAU MESSAGE OU RÉPONSE
        else {

            let nouveauMessage = Message(
                text: texte,
                date: .now,
                isSentByMe: true,
                replyToText: replyingTo?.text
            )

            messages.append(nouveauMessage)
            replyingTo = nil
        }

        textMessage = ""
    }

    // ENVOYER FICHIER
    private func envoyerFichier() {

        guard let fichier = selectedFile else { return }

        let nouveauMessage = Message(
            text: "📎 \(fichier.lastPathComponent)",
            date: .now,
            isSentByMe: true
        )

        messages.append(nouveauMessage)
        selectedFile = nil
    }
}

#Preview {
    msgPrivate(student: students[0])
}
