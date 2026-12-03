import Foundation
import SwiftData
import SwiftUI

@Model final class StudentProfil {
    var firstName : String
    var lastName : String
    var age : Int
    var grade : Grades
    var role : Roles
    var subject : String
    var note : String
    var needsHelp : Bool //si l'élève a besoin d'aide
    var image : String
    
    init(firstName: String, lastName: String, age: Int, grade:  Grades, role :  Roles, subject : String, note : String, needsHelp : Bool = false, image : String) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.grade = grade
        self.role = role
        self.subject = subject
        self.note = note
        self.needsHelp = needsHelp //besoin d'aide
        self.image = image
    }
}

var students : [StudentProfil] = [StudentProfil(firstName: "Sophie", lastName: "Dubois", age: 17, grade:  .premiere , role:  .teacher , subject: "anglais", note: "Élèves sérieuse et demandeur de travail", image: "Sophie"),
                                  StudentProfil(firstName: "Lucas", lastName: "Dubont", age: 17, grade:  .premiere , role:  .student , subject: "anglais", note: "Élèves sérieuse et demandeur de travail", image: "Lucas"),
                                  StudentProfil(firstName: "Lucia", lastName: "Caminos", age: 17, grade:  .premiere , role:  .student , subject: "anglais", note: "Élèves sérieuse et demandeur de travail", image: "Lucia"),
                                  StudentProfil(firstName: "Patrice", lastName: "Costa", age: 17, grade:  .premiere , role:  .teacher , subject: "Français", note: "Élèves sérieuse et demandeur de travail", image: "Patrice"),
                                  StudentProfil(firstName: "Anne", lastName: "Hulo", age: 17, grade:  .premiere , role:  .assistant , subject: "anglais", note: "Élèves sérieuse et demandeur de travail", image: "aesh")]

var teachers : [StudentProfil] = [StudentProfil(firstName: "Mathieu", lastName: "Didero", age: 17, grade:  .premiere , role:  .teacher , subject: "Maths", note: "Élèves sérieuse et demandeur de travail", image: "Mathieu")]

var assistants : [StudentProfil] = [StudentProfil(firstName: "Enzo", lastName: "Lefebvre", age: 17, grade:  .premiere , role:  .student , subject: "anglais", note: "Élèves sérieuse et demandeur de travail", image: "Enzo")]




enum Grades : Codable {
    
    case second, premiere , terminale, sixieme, cinquieme, quatriemeC, troisieme //Collège : + "6ème", "5ème", "4ème C", "3ème"
    
    var name : String {
        switch self {
        case .second :
            return "2nd"
        case .premiere :
            return "1ère"
        case .terminale :
            return "Terminale"
        case .sixieme:
            return "6ème"
        case .cinquieme:
            return "5ème"
        case .quatriemeC:
            return "4ème C"
        case .troisieme:
            return "3ème"
            
        }
    }
}

enum Roles : Codable {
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

enum tags: String, CaseIterable, Hashable, Codable {
    case maths, francais, physique, chimie, anglais, svt, eps, arts, musique, histoire, geographie, espagnol, allemand, chinois, dys, AESH, anxiete, coordination, troubleAttention, troubleOral, TDAH, autisme, hpi, particulariteSensorielle, autreParticularite
    
    var name: String{
        switch self{
        case .maths:
            return "Maths"
        case .francais:
            return "Français"
        case .physique:
            return "Physique"
        case .chimie:
            return "Chimie"
        case .anglais:
            return "Anglais"
        case .svt:
            return "SVT"
        case .eps:
            return "EPS"
        case .arts:
            return "Arts"
        case .musique:
            return "Musique"
        case .histoire:
            return "Histoire"
        case .geographie:
            return "Géographie"
        case .espagnol:
            return "Espagnol"
        case .allemand:
            return "Allemand"
        case .chinois:
            return "Chinois"
        case .dys:
            return "DYS"
        case .AESH:
            return "AESH"
        case .anxiete:
            return "Anxiété"
        case .coordination:
            return "Coordination"
        case .troubleAttention:
            return "Trouble de l'attention"
        case .troubleOral:
            return "Trouble à l'oral"
        case .TDAH:
            return "TDAH"
        case .autisme:
            return "Autisme"
        case .hpi:
            return "HPI"
        case .particulariteSensorielle:
            return "Particularité sensorielle"
        case .autreParticularite:
            return "Autre particularité"
        }
    }
    
    var color: Color{
        switch self{
        case .maths, .francais, .physique, .chimie, .anglais, .svt, .eps, .arts, .musique, .histoire, .geographie, .espagnol, .allemand, .chinois :
            return Color.subject
        case .dys, .AESH, .anxiete, .coordination, .troubleAttention, .troubleOral, .TDAH, .autisme, .hpi, .particulariteSensorielle, .autreParticularite :
            return Color.special
        }
    }
}

struct Posts: Hashable{
    var user: StudentProfil
    var textPost: String
    var datePost: Date
    var titlePost: String
    var tagsPost: [tags]
    var isBookmarked: Bool
    var isLiked: Bool
}

var user1 = StudentProfil(firstName: "Oscar", lastName: "Piastri", age: 25, grade: .premiere, role: .assistant, subject: "anglais", note: "Podium dernier GP", image: "")

var posts = [
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    
]

struct Message: Identifiable {
    var id = UUID()
    var text: String
    var date: Date
    var isSentByMe: Bool
}


