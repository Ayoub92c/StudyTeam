
import Foundation
import SwiftData

@Model
final class Message {

    @Attribute(.unique) var id: UUID

    var conversationID: String
    var text: String
    var date: Date
    var isSentByMe: Bool

    var replyToID: UUID?
    var replyToText: String?

    var isDeleted: Bool
    var isEdited: Bool

    @Attribute(.externalStorage)
    var imageData: Data?

    var imageName: String?

    init(
        id: UUID = UUID(),
        conversationID: String,
        text: String,
        date: Date = .now,
        isSentByMe: Bool,
        replyToID: UUID? = nil,
        replyToText: String? = nil,
        isDeleted: Bool = false,
        isEdited: Bool = false,
        imageData: Data? = nil,
        imageName: String? = nil
    ) {
        self.id = id
        self.conversationID = conversationID
        self.text = text
        self.date = date
        self.isSentByMe = isSentByMe
        self.replyToID = replyToID
        self.replyToText = replyToText
        self.isDeleted = isDeleted
        self.isEdited = isEdited
        self.imageData = imageData
        self.imageName = imageName
    }
}
