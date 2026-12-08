import Foundation

struct Message: Identifiable {
    var id = UUID()
    var text: String
    var date: Date
    var isSentByMe: Bool
    var replyToText: String? = nil
    var isDeleted: Bool = false
}
