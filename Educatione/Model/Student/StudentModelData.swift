//
//  StudentModelData.swift
//  Educatione
//
//  Created by Apprenant 20 on 07/12/2026.
//

import Foundation
import SwiftData
import SwiftUI

@available(iOS 26, *)
@Model
class StudentProfil: Profil {
    var grade : Grades // Pour profil étudiant
    var subject : Subject // Pour profil étudiant
    var note : String// Pour profil étudiant
    var needsHelp : Bool //si l'élève a besoin d'aide
    var indicators : [StudentIndicator]? // Pour profil étudiant
    var problems : StudentProblem?
    
    
    // Champs supplémentaires pour les nouveaux formulaires issus de NouveauProfilView (resteront à `nil` pour les enregistrements existants)
        var photoData : Data?
        var selectedSubjectsRaw : [String]?
        var neuroTagsRaw : [String]?
        var quietSpaceAndExtraTime : Bool?
        var voiceSynthesisAndAudio : Bool?
        var aeshHoursPerWeek : Double?
        var recommendedFontSize : Int?
        var problemTags : [String]?
    
    
    init(
        firstName: String,
        lastName: String,
        age: Int,
        grade:  Grades,
        role :  Roles,
        subject : Subject,
        note : String,
        needsHelp : Bool = false,
        image : String,
        indicators : [StudentIndicator]?,
        problems : StudentProblem?, //.hpi, .needHelp, etc
    //new
        photoData: Data? = nil,
        selectedSubjectsRaw: [String]? = nil,
        neuroTagsRaw: [String]? = nil,
        quietSpaceAndExtraTime: Bool? = nil,
        voiceSynthesisAndAudio: Bool? = nil,
        aeshHoursPerWeek: Double? = nil,
        recommendedFontSize: Int? = nil,
        problemTags: [String]? = nil  //«Tags de vigilance»
    ) {
        self.grade = grade
        self.subject = subject
        self.note = note
        self.needsHelp = needsHelp //besoin d'aide
        self.indicators = indicators
        self.problems = problems
        super.init(firstName: firstName, lastName: lastName, age: age, role: role, image: image)
        //new
        self.photoData = photoData
        self.selectedSubjectsRaw = selectedSubjectsRaw
        self.neuroTagsRaw = neuroTagsRaw
        self.quietSpaceAndExtraTime = quietSpaceAndExtraTime
        self.voiceSynthesisAndAudio = voiceSynthesisAndAudio
        self.aeshHoursPerWeek = aeshHoursPerWeek
        self.recommendedFontSize = recommendedFontSize
        self.problemTags = problemTags
    }
}

var students : [StudentProfil] = [StudentProfil(firstName: "Sophie", lastName: "Dubois", age: 17, grade:  .premiere , role:  .teacher , subject: .anglais, note: "Élèves sérieuse et demandeur de travail", image: "Sophie", indicators: [.memoryProblem], problems: .hpi),
                                  StudentProfil(firstName: "Lucas", lastName: "Dubont", age: 17, grade:  .premiere , role:  .student , subject: .anglais, note: "Élèves sérieuse et demandeur de travail", image: "Lucas", indicators: [.goodComprehension], problems: .needHelp),
                                  StudentProfil(firstName: "Lucia", lastName: "Caminos", age: 17, grade:  .premiere , role:  .student , subject: .anglais, note: "Élèves sérieuse et demandeur de travail", image: "Lucia", indicators: nil , problems: nil),
                                  StudentProfil(firstName: "Patrice", lastName: "Costa", age: 17, grade:  .premiere , role:  .teacher , subject: .francais, note: "Élèves sérieuse et demandeur de travail", image: "Patrice", indicators: nil, problems: nil),
                                  StudentProfil(firstName: "Anne", lastName: "Hulo", age: 17, grade:  .premiere , role:  .assistant , subject: .anglais, note: "Élèves sérieuse et demandeur de travail", image: "aesh", indicators: [.goodComprehension, .concentrationDifficulty], problems: nil)]


enum Grades : String {
    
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

extension Grades: nonisolated Codable {}

enum StudentProblem: String, Codable {
    case hpi, needHelp
    
    var name: String {
        switch self {
        case .hpi:
            return "HPI"
        case .needHelp :
            return "Besoin d'aide"
        }
    }
    
    var color: Color {
        switch self {
        case .hpi :
            return .blue
        case .needHelp :
            return .orange
        }
    }
}

enum StudentIndicator: String, Codable{
    case memoryProblem, goodComprehension, concentrationDifficulty
    
    var name: String {
        switch self {
        case .memoryProblem :
            return "Soucis de Mémorisation"
        case .goodComprehension :
            return "Bonne compréhension"
        case .concentrationDifficulty :
            return "Difficulté de concentration"
        }
    }
    
    var image: String {
        switch self {
        case .memoryProblem :
            return "brain.head.profile"
        case .goodComprehension :
            return "checkmark"
        case .concentrationDifficulty :
            return "eye"
        }
    }
    var color: Color {
        switch self {
        case .memoryProblem :
            return .special
        case .goodComprehension :
            return .fileType
        case .concentrationDifficulty :
            return .special
        }
    }
}

enum Subject: String, Codable, CaseIterable, Hashable {
    case maths, francais, physique, chimie, anglais, svt, eps, arts, musique, histoire, geographie, espagnol, allemand, chinois
    
    var name: String {
        switch self {
            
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
            
        }
    }
    var color: Color{
        switch self{
        case .maths, .francais, .physique, .chimie, .anglais, .svt, .eps, .arts, .musique, .histoire, .geographie, .espagnol, .allemand, .chinois :
            return Color.subject
        }
    }
}

//enum 

func studentDataInsert(context: ModelContext) {
    let descriptor = FetchDescriptor<StudentProfil>()
    let existingCount = (try? context.fetchCount(descriptor)) ?? 0
        guard existingCount == 0 else { return }
    for student in students {
        context.insert(student)
    }
}




