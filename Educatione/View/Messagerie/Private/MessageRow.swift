
import SwiftUI

struct MessageRow: View {

    let message: Message

    let onReply: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void

    var body: some View {

        HStack {

            if message.isSentByMe {
                Spacer()
            }

            VStack(
                alignment: message.isSentByMe ? .trailing : .leading,
                spacing: 5
            ) {

                if let reply = message.replyToText,
                   !message.isDeleted {

                    Text(reply)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(8)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                Text(message.text)
                    .italic(message.isDeleted)
                    .padding(12)
                    .foregroundStyle(
                        message.isDeleted
                        ? .gray
                        : (message.isSentByMe ? .white : .black)
                    )
                    .background(
                        message.isDeleted
                        ? Color.gray.opacity(0.15)
                        : (message.isSentByMe ? Color.blue : Color(.systemGray5))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .onTapGesture(count: 2) {
                        if message.isSentByMe && !message.isDeleted {
                            onEdit()
                        }
                    }
                    .contextMenu {

                        if !message.isDeleted {
                            Button(action: onReply) {
                                Label(
                                    "Répondre",
                                    systemImage: "arrowshape.turn.up.left"
                                )
                            }
                        }

                        if message.isSentByMe && !message.isDeleted {

                            Button(action: onEdit) {
                                Label("Modifier", systemImage: "pencil")
                            }

                            Button(role: .destructive, action: onDelete) {
                                Label("Supprimer", systemImage: "trash")
                            }
                        }
                    }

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
