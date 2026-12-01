//
//  NewProfileFormDraft.swift
//  Educatione
//
//  Created by apprenant91 on 30/11/2026.
//

import Foundation
import SwiftData

struct NewProfileFormDraft {
    // 1. (Identité de l'élève)
    var firstName: String = ""
    var lastName: String = ""
    var age: Int = 14
    var grade: String = "4ème C"
    var role: String = Roles.student.name
    var photoData: Data? = nil
    
    // 2. (Matières avec aménagements requis)
    var selectedSubjects: Set<String> = [
        "Mathématiques",
        "Physique",
        "SVT (Biologie & Géologie)",
        "Langues vivantes (LV1/LV2)"
    ]

    // 3. (Profil neurodiversity & particularités)
    var selectedNeuroProfiles: Set<String> = [
        "HPI",
        "Autre particularité"
    ]

    // 4. (Dispositifs et aménagements en classe)
    var quietSpaceAndExtraTime: Bool = true
    var voiceSynthesisAndAudio: Bool = true
    var aeshHoursPerWeek: Double = 12
    var recommendedFontSize: Int = 16

    // 5. (Notes, tags de problématique & Besoin d'aide)
    var note: String = ""
    var customTagInput: String = ""
    var problemTags: [String] = []
    var needsHelp: Bool = true

    static let maxTagLength = 20

    // Listes d'options prêtes à l'emploi pour l'écran
    static let availableGrades: [String] = [
        "6ème", "5ème", "4ème C", "3ème",
        Grades.second.name, Grades.premiere.name, Grades.terminale.name
    ]

    static let availableSubjects: [String] = [
        "Mathématiques",
        "Physique",
        "Chimie",
        "Histoire-Géographie",
        "SVT (Biologie & Géologie)",
        "Français",
        "Langues vivantes (LV1/LV2)"
    ]

    static let neuroProfiles: [String] = [
        "DYS (Dyslexie, Dyspraxie...)",
        "TDAH",
        "Trouble de l'attention",
        "HPI",
        "Trouble du langage oral",
        "AESH",
        "Particularité sensorielle",
        "Coordination",
        "Anxiété scolaire",
        "Autre particularité"
    ]

    // Tags de vigilance ( 20 caractères max)
    static let presetProblemTags: [String] = [
        "Sensibilité bruit",
        "Schémas visuels",
        "Travail en binôme",
        "Consignes courtes",
        "Pause attention",
        "Repères visuels",
        "Éclairage doux",
        "Place près sortie",
        "Surcharge sensorielle",
        "Temps de réponse",
        "Éviter l'implicite",
        "Transitions douces",
        "Moins d'écrit",
        "Police aérée",
        "Évaluation adaptée"
    ]

    mutating func addTag(_ rawTag: String) {
        let trimmed = rawTag.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let limited = String(trimmed.prefix(Self.maxTagLength))

        let alreadyExists = problemTags.contains {
            $0.compare(limited, options: [.caseInsensitive, .diacriticInsensitive]) == .orderedSame
        }
        guard !alreadyExists else { return }

        problemTags.append(limited)
    }

    mutating func addCustomTag() {
        addTag(customTagInput)
        customTagInput = ""
    }

    mutating func removeTag(_ tag: String) {
        problemTags.removeAll { $0 == tag }
    }

    // Construit StudentProfil à partir du modèle Data.swift existant, sans modifier Data.swift.
    func makeStudentProfil() -> StudentProfil {
        let subjectsSummary = selectedSubjects.isEmpty
            ? "Aucune matière"
            : selectedSubjects.sorted().joined(separator: ", ")

        var extraDetails: [String] = []
        if !selectedNeuroProfiles.isEmpty {
            extraDetails.append("Profils: \(selectedNeuroProfiles.sorted().joined(separator: ", "))")
        }
        if !problemTags.isEmpty {
            extraDetails.append("Tags: \(problemTags.joined(separator: ", "))")
        }
        extraDetails.append("AESH: \(Int(aeshHoursPerWeek))h/sem")
        extraDetails.append("Police: \(recommendedFontSize)pt")
        if quietSpaceAndExtraTime { extraDetails.append("Espace calme & tiers-temps") }
        if voiceSynthesisAndAudio { extraDetails.append("Synthèse vocale") }
        if needsHelp { extraDetails.append("Besoin d'aide") }

        let trimmedNote = note.trimmingCharacters(in: .whitespacesAndNewlines)
        let combinedNote = ([trimmedNote] + extraDetails)
            .filter { !$0.isEmpty }
            .joined(separator: " | ")

        return StudentProfil(
            firstName: firstName.trimmingCharacters(in: .whitespacesAndNewlines),
            lastName: lastName.trimmingCharacters(in: .whitespacesAndNewlines),
            age: age,
            grade: grade,
            role: role,
            subject: subjectsSummary,
            note: combinedNote
        )
    }
}
