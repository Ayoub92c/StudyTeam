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
    var user: TeacherAssistantProfil?
    var textPost: String
    var datePost: Date
    var titlePost: String
    var tagsPost: [Tags]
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

var posts = [
    Posts(user: teachers[0],
          textPost: """
          J'ai lu "Guide de l'enseignant débutant" de Fabienne Ramond et c'est un ouvrage que je conseil à tous les nouveaux profs !
          """,
          datePost: Date.now,
          titlePost: "Conseil lecture",
          tagsPost: [.professeur],
          isBookmarked: false,
          isLiked: false),
    Posts(user: assistants[0], textPost: """
          Suite à la Conférence nationale du handicap d'octobre 2026, je vous invite à vous renseigner sur les orientations ministérielles qui tendent à inscrire l'action des AESH dans une stratégie globale d'accessibilité des apprentissages (intervention possible auprès d'un groupe d'élèves à besoins éducatifs particuliers) plutôt que dans un accompagnement individuel strictement isolé.
          """, datePost: Date.now, titlePost: "Consignes AESH", tagsPost: [.AESH], isBookmarked: false, isLiked: false),
    Posts(user: teachers[0], textPost: """
          J'ai trouvé un article qui mentionne des méthodes pour aider à décomposer les consignes pour mieux m'adapter à une de mes élèves qui est dyscalculique. Je vous donne le lien ici: https://www.vousnousils.fr/2025/05/12/comment-enseigner-les-maths-a-un-eleve-dyscalculique-692489
          """, datePost: Date.now, titlePost: "Adaptation des consignes pour élèves DYS", tagsPost: [.maths,.dys], isBookmarked: false, isLiked: false),
    
]

enum Tags: String, CaseIterable, Hashable, Codable {
    case maths, francais, physique, chimie, anglais, svt, eps, arts, musique, histoire, geographie, espagnol, allemand, chinois, dys, anxiete, coordination, troubleAttention, troubleOral, TDAH, autisme, hpi, particulariteSensorielle, autreParticularite, professeur, AESH
    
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
        case .professeur:
            return "Prof"
        }
    }
    
    var color: Color{
        switch self{
        case .maths, .francais, .physique, .chimie, .anglais, .svt, .eps, .arts, .musique, .histoire, .geographie, .espagnol, .allemand, .chinois :
            return Color.subject
        case .dys, .anxiete, .coordination, .troubleAttention, .troubleOral, .TDAH, .autisme, .hpi, .particulariteSensorielle, .autreParticularite :
            return Color.special
        case .AESH, .professeur :
            return Color.fileType
        }
    }
}

func postDataInsert(context: ModelContext) {
    let descriptor = FetchDescriptor<Posts>()
    //là tu comptes le nombre de post qui existe et tu verifies que t'es a 0 sinon ça veut dire qu'un post existe deja
    let existingCount = (try? context.fetchCount(descriptor)) ?? 0
        guard existingCount == 0 else { return }
    for post in posts {
        context.insert(post)
    }
}

