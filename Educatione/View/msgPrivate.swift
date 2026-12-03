import SwiftUI
struct msgPrivate: View {

    var student: StudentProfil
    @State private var textMessage = ""
    @State private var messages: [Message] = [
        Message(
            text: "Bonjour ! Comment vas-tu ?",
            date: Date.now,
            isSentByMe: false
        ),
        Message(
            text: "Bonjour, je vais bien merci !",
            date: Date.now,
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
                ScrollViewReader { proxy in

                    ScrollView {

                        VStack(spacing: 12) {

                            ForEach(messages) { message in

                                HStack {

                                    if message.isSentByMe {
                                        Spacer()
                                    }

                                    VStack(alignment: message.isSentByMe ? .trailing : .leading, spacing: 5) {

                                        Text(message.text)
                                            .padding(12)
                                            .foregroundStyle(
                                                message.isSentByMe ? .white : .black
                                            )
                                            .background(
                                                message.isSentByMe ? Color.blue : Color(.systemGray5)
                                            )
                                            .clipShape(RoundedRectangle(cornerRadius: 18))

                                        Text(message.date.formatted(date: .omitted, time: .shortened))
                                            .font(.caption2)
                                            .foregroundStyle(.gray)
                                    }

                                    if !message.isSentByMe {
                                        Spacer()
                                    }
                                }
                                .id(message.id)
                            }
                        }
                        .padding(.horizontal, 5)
                    }
                    .onChange(of: messages.count) {
                        if let lastMessage = messages.last {
                            withAnimation {
                                proxy.scrollTo(lastMessage.id, anchor: .bottom)
                            }
                        }
                    }
                }

                // BARRE DE MESSAGE
                HStack(spacing: 12) {

                    Image(systemName: "plus")
                        .font(.title2)

                    TextField("Message...", text: $textMessage, axis: .vertical)
                        .lineLimit(1...4)

                    Button(action: envoyerMessage) {
                        Image(systemName: "paperplane.fill")
                            .font(.title2)
                            .foregroundStyle(.blue)
                    }
                    .disabled(textMessage.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding()
                .background(.white)
                .clipShape(Capsule())
            }
            .padding()
        }
    }

    // ENVOYER UN MESSAGE
    private func envoyerMessage() {

        let texte = textMessage.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !texte.isEmpty else { return }
        
        let nouveauMessage = Message(
            text: texte,
            date: Date.now,
            isSentByMe: true
        )

        messages.append(nouveauMessage)
        textMessage = ""
    }
}

#Preview {
    msgPrivate(student: students[0])
}
