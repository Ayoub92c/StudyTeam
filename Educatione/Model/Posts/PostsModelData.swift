//
//  PostsModelData.swift
//  Educatione
//
//  Created by Apprenant 20 on 07/12/2026.
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Posts {
    // Relationships in SwiftData should generally be optional
    var user: TeacherAssistantProfil?
    var textPost: String
    var datePost: Date
    var titlePost: String
    var tagsPost: [Tags] // Make sure Tags conforms to Codable
    var isBookmarked: Bool
    var isLiked: Bool
    
    init(
        user: TeacherAssistantProfil? = nil,
        textPost: String,
        datePost: Date = .now,
        titlePost: String,
        tagsPost: [Tags] = [],
        isBookmarked: Bool = false,
        isLiked: Bool = false
    ) {
        self.user = user
        self.textPost = textPost
        self.datePost = datePost
        self.titlePost = titlePost
        self.tagsPost = tagsPost
        self.isBookmarked = isBookmarked
        self.isLiked = isLiked
    }
}

var user1 = StudentProfil(firstName: "Oscar", lastName: "Piastri", age: 25, grade: .premiere, role: .assistant, subject: .anglais, note: "Podium dernier GP", image: "", indicators: [], problems: [])

var posts = [
    Posts(user: teachers[0],
          textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """,
          datePost: Date.now,
          titlePost: "POKEMON ATTRAPEZ",
          tagsPost: [.maths,.AESH],
          isBookmarked: false,
          isLiked: false),
    Posts(user: teachers[0], textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.francais,.AESH], isBookmarked: false, isLiked: false),
    Posts(user: teachers[0], textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.dys], isBookmarked: false, isLiked: false),
    
]

enum Tags: String, CaseIterable, Hashable, Codable {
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
