import Foundation
import SwiftData
import SwiftUI

@available(iOS 26, *)
@Model
class Profil : Equatable {
    var firstName : String
    var lastName : String
    var age : Int
    var role : Roles
    var image : String
    
    init(firstName: String, lastName: String, age: Int, role: Roles, image: String) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.role = role
        self.image = image
    }
}

enum Roles : String {
    case teacher, student , assistant
    
    var name : String {
        switch self {
        case .teacher :
            return "Prof"
        case .student :
            return "Élève"
        case .assistant :
            return "AESH"
            
        }
    }
}

extension Roles: nonisolated Codable {}
