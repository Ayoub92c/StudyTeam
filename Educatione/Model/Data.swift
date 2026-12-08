
import Foundation
import SwiftData
import SwiftUI

@available(iOS 26, *)
@Model
class Profil: Equatable, Hashable {

    var id: UUID?

    var firstName: String
    var lastName: String
    var age: Int
    var role: Roles
    var image: String

    init(
        firstName: String,
        lastName: String,
        age: Int,
        role: Roles,
        image: String,
        id: UUID? = UUID()
    ) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.role = role
        self.image = image
    }
}

enum Roles: Codable {
    case teacher
    case student
    case assistant

    var name: String {
        switch self {
        case .teacher:
            return "Prof"
        case .student:
            return "Élève"
        case .assistant:
            return "AESH"
        }
    }
}
