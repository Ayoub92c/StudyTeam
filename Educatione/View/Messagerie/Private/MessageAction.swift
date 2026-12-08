
import SwiftUI
import Combine

final class MessageAction: ObservableObject {

    @Published var replyingTo: Message?
    @Published var editingMessage: Message?

    // MARK: - REPONDRE

    func reply(to message: Message) {
        replyingTo = message
        editingMessage = nil
    }

    func cancelReply() {
        replyingTo = nil
    }

    // MARK: - MODIFIER

    func startEditing(_ message: Message) {
        editingMessage = message
        replyingTo = nil
    }

    func cancelEditing() {
        editingMessage = nil
    }

    // MARK: - SUPPRIMER

    func delete(_ message: Message, from messages: inout [Message]) {

        guard let index = messages.firstIndex(
            where: { $0.id == message.id }
        ) else {
            return
        }

        messages[index].text = "Ce message a été supprimé"
        messages[index].replyToText = nil
        messages[index].isDeleted = true

        if editingMessage?.id == message.id {
            editingMessage = nil
        }

        if replyingTo?.id == message.id {
            replyingTo = nil
        }
    }
}
