
//NewProfileFormDraft.swift



import Foundation
import SwiftData
import SwiftUI

struct NewProfileFormDraft {
 
    // 1. (Identité de l'élève)
    var firstName: String = ""
    var lastName: String = ""
    var age: Int = 14
    var grade: Grades = .premiere
    var role: Roles = .assistant
    var hasPhoto: Bool = false
    var photoData: Data? = nil
    var image: String = ""

    var selectedSubjects: Set<Subject> = [.maths, .physique, .svt, .anglais]
       


    // 3. (Profil neurodiversity & particularités)
    var selectedNeuroProfiles: Set<Tags> = [.hpi, .autreParticularite]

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

    
    //nettoie le texte saisi (supprime les espaces inutiles), limite sa longueur à 20 caractères maximum, vérifie qu'il n'existe pas déjà (sans tenir compte des majuscules ni des accents) et l'ajoute à la liste problemTags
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

    
    //ajoute le tag personnalisé saisi dans le champ customTagInput via addTag, puis réinitialise le champ de saisie à vide
    mutating func addCustomTag() {
        addTag(customTagInput)
        customTagInput = ""
    }

    
    //supprime le tag sélectionné de la liste problemTags
    mutating func removeTag(_ tag: String) {
        problemTags.removeAll { $0 == tag }
    }

    // Construit StudentProfil à partir du modèle Data.swift existant, sans modifier Data.swift.
        func makeStudentProfil() -> StudentProfil {
        let subjectsSummary = selectedSubjects.isEmpty
            ? "Aucune matière"
            : selectedSubjects.map(\.name).sorted().joined(separator: ", ")

        let primarySubject: Subject = selectedSubjects.first ?? .maths

        var extraDetails: [String] = []
        if !selectedSubjects.isEmpty {
            extraDetails.append("Matières: \(subjectsSummary)")
        }
        if !selectedNeuroProfiles.isEmpty {
            let neuroNames = selectedNeuroProfiles.map(\.name).sorted().joined(separator: ", ")
            extraDetails.append("Profils: \(neuroNames)")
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
            subject: primarySubject,
            note: combinedNote,
            needsHelp: needsHelp,
            image: image,
            indicators: [],
            problems: []
        )
    }
    }
