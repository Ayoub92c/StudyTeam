
import SwiftUI
import Combine

final class MessageAction: ObservableObject {

    @Published var replyingTo: Message?
    @Published var editingMessage: Message?

    func reply(to message: Message) {
        replyingTo = message
        editingMessage = nil
    }

    func cancelReply() {
        replyingTo = nil
    }

    func startEditing(_ message: Message) {
        editingMessage = message
        replyingTo = nil
    }

    func cancelEditing() {
        editingMessage = nil
    }
}
