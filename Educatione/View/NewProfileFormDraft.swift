//import Foundation
//import SwiftData
//
//struct NewProfileFormDraft {
//    // 1. (Identité de l'élève)
//    var firstName: String = ""
//    var lastName: String = ""
//    var age: Int = 14
//    var grade: String = "4ème C"
//    var role: String = Roles.student.name
//    var hasPhoto: Bool = false
//    var image: String
//
//    // 2. (Matières avec aménagements requis)
//    var selectedSubjects: Set<String> = [
//        "Mathématiques",
//        "Physique",
//        "SVT (Biologie & Géologie)",
//        "Langues vivantes (LV1/LV2)"
//    ]
//
//
//    // 3. (Profil neurodiversity & particularités)
//    var selectedNeuroProfiles: Set<String> = [
//        "HPI",
//        "Autre particularité"
//    ]
//
//    // 4. (Dispositifs et aménagements en classe)
//    var quietSpaceAndExtraTime: Bool = true
//    var voiceSynthesisAndAudio: Bool = true
//    var aeshHoursPerWeek: Double = 12
//    var recommendedFontSize: Int = 16
//
//    // 5. (Notes & Besoin d'aide)
//    var note: String = ""
//    var quickIdeaInput: String = ""
//    var needsHelp: Bool = true
//
//    // Listes d'options prêtes à l'emploi pour l'écran
//    static let availableGrades: [String] = [
//        "6ème", "5ème", "4ème C", "3ème",
//        Grades.second.name, Grades.premiere.name, Grades.terminale.name
//    ]
//
//    static let availableSubjects: [String] = [
//        "Mathématiques",
//        "Physique",
//        "Chimie",
//        "Histoire-Géographie",
//        "SVT (Biologie & Géologie)",
//        "Français",
//        "Langues vivantes (LV1/LV2)"
//    ]
//
//    static let neuroProfiles: [String] = [
//        "DYS (Dyslexie, Dyspraxie...)",
//        "TDAH",
//        "Trouble de l'attention",
//        "HPI",
//        "Trouble du langage oral",
//        "AESH",
//        "Particularité sensorielle",
//        "Coordination",
//        "Anxiété scolaire",
//        "Autre particularité"
//    ]
//
//    static let quickNoteChips: [String] = [
//        "+ Sensibilité bruit",
//        "+ Schémas visuels",
//        "+ Travail en binôme"
//    ]
//
//    mutating func appendQuickIdea(_ chip: String) {
//        let cleaned = chip.hasPrefix("+ ") ? String(chip.dropFirst(2)) : chip
//        if note.isEmpty {
//            note = cleaned
//        } else {
//            note += " \(cleaned)"
//        }
//    }
//
//    mutating func addCustomIdea() {
//        let trimmed = quickIdeaInput.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return }
//        if note.isEmpty {
//            note = trimmed
//        } else {
//            note += "\n\(trimmed)"
//        }
//        quickIdeaInput = ""
//    }
//
//    // Collecte un objet modèle StudentProfil existant à partir de Data.swift
//    // sans modifier les fichiers Data.swift et EducationeApp.swift eux-mêmes.
//    func makeStudentProfil() -> StudentProfil {
//        let subjectsSummary = selectedSubjects.isEmpty
//            ? "Aucune matière"
//            : selectedSubjects.sorted().joined(separator: ", ")
//
//        var extraDetails: [String] = []
//        if !selectedNeuroProfiles.isEmpty {
//            extraDetails.append("Profils: \(selectedNeuroProfiles.sorted().joined(separator: ", "))")
//        }
//        extraDetails.append("AESH: \(Int(aeshHoursPerWeek))h/sem")
//        extraDetails.append("Police: \(recommendedFontSize)pt")
//        if quietSpaceAndExtraTime { extraDetails.append("Espace calme & tiers-temps") }
//        if voiceSynthesisAndAudio { extraDetails.append("Synthèse vocale") }
//        if needsHelp { extraDetails.append("Besoin d'aide") }
//
//        let trimmedNote = note.trimmingCharacters(in: .whitespacesAndNewlines)
//        let combinedNote = ([trimmedNote] + extraDetails)
//            .filter { !$0.isEmpty }
//            .joined(separator: " | ")
//
//        return StudentProfil(
//            firstName: firstName.trimmingCharacters(in: .whitespacesAndNewlines),
//            lastName: lastName.trimmingCharacters(in: .whitespacesAndNewlines),
//            age: age,
//            grade: grade,
//            role: role,
//            subject: image,
//            note: subjectsSummary,
//            image: combinedNote
//           
//        )
//    }
//}
