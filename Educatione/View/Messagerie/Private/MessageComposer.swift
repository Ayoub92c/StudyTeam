
import SwiftUI

struct MessageComposer: View {

    @Binding var textMessage: String

    let replyingTo: Message?
    let editingMessage: Message?

    let onSend: () -> Void
    let onAttach: () -> Void
    let onCancelReply: () -> Void
    let onCancelEdit: () -> Void

    var body: some View {

        VStack(spacing: 8) {

            if let reply = replyingTo {
                preview(
                    title: "Réponse à",
                    text: reply.text,
                    onCancel: onCancelReply
                )
            }

            if editingMessage != nil {
                preview(
                    title: "Modification du message",
                    onCancel: onCancelEdit
                )
            }

            HStack(spacing: 12) {

                Button(action: onAttach) {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundStyle(.black)
                }

                TextField(
                    "Message...",
                    text: $textMessage,
                    axis: .vertical
                )
                .lineLimit(1...4)

                Button(action: onSend) {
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

    private func preview(
        title: String,
        text: String? = nil,
        onCancel: @escaping () -> Void
    ) -> some View {

        HStack {

            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.blue)

                if let text {
                    Text(text)
                        .font(.caption)
                        .lineLimit(1)
                }
            }

            Spacer()

            Button(action: onCancel) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.gray)
            }
        }
        .padding(10)
        .background(Color.gray.opacity(0.15))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
