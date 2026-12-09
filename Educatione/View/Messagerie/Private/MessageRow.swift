
import SwiftUI
import UIKit
import PDFKit

struct MessageRow: View {

    let message: Message

    let onReply: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void

    @State private var showPDF = false

    private var isPDF: Bool {
        message.imageName?.lowercased().hasSuffix(".pdf") ?? false
    }

    var body: some View {

        HStack {

            if message.isSentByMe {
                Spacer()
            }

            VStack(
                alignment: message.isSentByMe ? .trailing : .leading,
                spacing: 5
            ) {

                // MARK: - Réponse

                if let reply = message.replyToText,
                   !message.isDeleted {

                    Text(reply)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(8)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                // MARK: - Message supprimé

                if message.isDeleted {

                    Text(message.text)
                        .italic()
                        .foregroundStyle(.gray)
                        .padding(12)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 18))

                } else {

                    // MARK: - PDF

                    if isPDF,
                       let data = message.imageData {

                        Button {
                            showPDF = true
                        } label: {

                            HStack(spacing: 10) {

                                Image(systemName: "doc.richtext.fill")
                                    .font(.title2)
                                    .foregroundStyle(.red)

                                VStack(alignment: .leading, spacing: 4) {

                                    Text(message.imageName ?? "Document PDF")
                                        .font(.subheadline)
                                        .foregroundStyle(.primary)
                                        .lineLimit(2)

                                    Text("Document PDF")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(12)
                            .background(
                                message.isSentByMe
                                ? Color.blue.opacity(0.12)
                                : Color.gray.opacity(0.15)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                        .sheet(isPresented: $showPDF) {

                            NavigationStack {

                                PDFViewer(data: data)
                                    .navigationTitle(
                                        message.imageName ?? "Document PDF"
                                    )
                                    .navigationBarTitleDisplayMode(.inline)
                                    .toolbar {

                                        ToolbarItem(placement: .topBarTrailing) {

                                            Button("Fermer") {
                                                showPDF = false
                                            }
                                        }
                                    }
                            }
                        }

                    } else if let data = message.imageData,
                              let image = UIImage(data: data) {

                        // MARK: - Photo

                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                    }

                    // MARK: - Texte

                    if !message.text.isEmpty {

                        Text(message.text)
                            .foregroundStyle(
                                message.isSentByMe ? .white : .black
                            )
                            .padding(12)
                            .background(
                                message.isSentByMe
                                ? Color.blue
                                : Color(.systemGray5)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                            .onTapGesture(count: 2) {

                                if message.isSentByMe {
                                    onEdit()
                                }
                            }
                    }
                }

                // MARK: - Modification

                if message.isEdited && !message.isDeleted {

                    Text("Modifié")
                        .font(.caption2)
                        .foregroundStyle(.gray)
                }

                // MARK: - Date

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

        // MARK: - Menu contextuel

        .contextMenu {

            if !message.isDeleted {

                Button(action: onReply) {

                    Label(
                        "Répondre",
                        systemImage: "arrowshape.turn.up.left"
                    )
                }

                if message.isSentByMe {

                    if !message.text.isEmpty {

                        Button(action: onEdit) {

                            Label(
                                "Modifier",
                                systemImage: "pencil"
                            )
                        }
                    }

                    Button(role: .destructive, action: onDelete) {

                        Label(
                            "Supprimer",
                            systemImage: "trash"
                        )
                    }
                }
            }
        }
    }
}
