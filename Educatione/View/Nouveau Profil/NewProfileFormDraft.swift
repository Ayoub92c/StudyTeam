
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
    var hasGoodComprehension: Bool = false // AJOUT : état pour "Bonne compréhension"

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
            let primarySubject: Subject = selectedSubjects.first ?? .maths

            // 1. Mappons les tags sélectionnés vers StudentIndicator (pour les badges situés en bas de la StudentCard).
            var indicatorsSet: Set<StudentIndicator> = []
            var problemsSet: Set<StudentProblem> = []
        

            for tag in selectedNeuroProfiles {
                switch tag {
                case .troubleAttention, .TDAH:
                    indicatorsSet.insert(.concentrationDifficulty)
                case .dys, .troubleOral, .autisme, .particulariteSensorielle, .coordination, .anxiete, .autreParticularite, .hpi:
                    indicatorsSet.insert(.memoryProblem)
                default:
                    break
                }
            }

            if needsHelp {
                problemsSet.insert(.needHelp)
            }
            if hasGoodComprehension {
            indicatorsSet.insert(.goodComprehension) // AJOUT : .goodComprehension si sélectionné
        }

            // 2. Image (si sur PhotosPicker — sauvegarder into the file, else take draft.image)
            var resolvedImageName = image
            if let photoData, let savedPath = Self.savePhotoToCache(photoData) {
                resolvedImageName = savedPath
            }

            // 3. Première ligne de la note (ou texte de repli si vide)
            let firstLine = note
                .components(separatedBy: .newlines)
                .first?
                .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let cardNote = firstLine.isEmpty ? "Aucune note" : firstLine

            return StudentProfil(
                firstName: firstName.trimmingCharacters(in: .whitespacesAndNewlines),
                lastName: lastName.trimmingCharacters(in: .whitespacesAndNewlines),
                age: age,
                grade: grade,
                role: role,
                subject: primarySubject,
                note: cardNote,
                needsHelp: needsHelp,
                image: resolvedImageName,
                indicators: Array(indicatorsSet),
                problems: Array(problemsSet),
                photoData: photoData,
                selectedSubjectsRaw: Array(selectedSubjects).map(\.rawValue),
                neuroTagsRaw: Array(selectedNeuroProfiles).map(\.name),
                quietSpaceAndExtraTime: quietSpaceAndExtraTime,
                voiceSynthesisAndAudio: voiceSynthesisAndAudio,
                aeshHoursPerWeek: aeshHoursPerWeek,
                recommendedFontSize: recommendedFontSize,
                problemTags: problemTags
            )
        }
    
    

    private static func savePhotoToCache(_ data: Data) -> String? {
        let fileName = "student_photo_\(UUID().uuidString).jpg"
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)
        do {
            try data.write(to: url, options: .atomic)
            return url.path
        } catch {
            return nil
        }
    }
}
