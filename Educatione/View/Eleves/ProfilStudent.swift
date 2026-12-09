//
//  ProfilStudent.swift
//  Educatione
//
//  Created by apprenant40 on 03/12/2026.
//

import SwiftUI
import SwiftData
import UIKit

struct ProfilStudent: View {
    
    @State var isConfirmationShown: Bool = false
    @State private var isEditingProfile: Bool = false //État de la navigation
    var profilStudent: StudentProfil
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    
    private func supprimerProfil() {
        modelContext.delete(profilStudent)
        dismiss()
    }
    
    // Vérifie si le profil a été créé via le formulaire étendu NouveauProfilView.
    private var hasExtendedFormData: Bool {
        profilStudent.selectedSubjectsRaw != nil ||
        profilStudent.neuroTagsRaw != nil ||
        profilStudent.quietSpaceAndExtraTime != nil ||
        profilStudent.voiceSynthesisAndAudio != nil ||
        profilStudent.aeshHoursPerWeek != nil ||
        profilStudent.recommendedFontSize != nil ||
        !(profilStudent.problemTags?.isEmpty ?? true)
    }
    
    // Restaure tous les éléments sélectionnés à partir de rawValue
    private var resolvedSubjects: [Subject] {
        if let rawList = profilStudent.selectedSubjectsRaw, !rawList.isEmpty {
            let mapped = rawList.compactMap { Subject(rawValue: $0) }
            return mapped.isEmpty ? [profilStudent.subject] : mapped
        }
        return [profilStudent.subject]
    }
    
    // Restaure les tags de neurodiversité depuis Tags.allCases en se basant sur le nom.
    private var resolvedNeuroTags: [Tags] {
        guard let names = profilStudent.neuroTagsRaw, !names.isEmpty else { return [] }
        return names.compactMap { name in
            Tags.allCases.first { $0.name == name }
        }
    }
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 16) {
                    headerCard
                    
                    if hasExtendedFormData {
                        extendedFormSections
                    } else {
                        legacyDatabaseSections
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
        }
        .toolbar {
            ToolbarOverflowMenu(content: {
                Button(action: { // Action Modifier
                    isEditingProfile = true //Action Modif
                }, label: {
                    Text("Modifier")
                })
                .buttonStyle(.glass)
                
                Button(role: .destructive, action: {
                    isConfirmationShown = true
                }, label: {
                    Text("Supprimer")
                })
                .buttonStyle(.glass)
            })
        }
        .alert("Êtes-vous sûr de vouloir supprimer ce profil ?",
               isPresented: $isConfirmationShown
        ) {
            Button("Supprimer", role: .destructive) {
                withAnimation {
                    supprimerProfil()
                }
            }
            Button("Annuler", role: .cancel) { }
        }
    
        //passage
        .navigationDestination(isPresented: $isEditingProfile) {
            NouveauProfilView(student: profilStudent)
        }
    }
    
    // MARK: - En-tête du profil (commun aux nouveaux élèves et aux élèves existants)
    private var headerCard: some View {
        VStack(spacing: 12) {
            avatarView
            
            Text("\(profilStudent.firstName) \(profilStudent.lastName)")
                .bold()
                .font(.title2)
                .multilineTextAlignment(.center)
            
            HStack(spacing: 8) {
                badgePill(text: "\(profilStudent.age) ans", color: .secondary.opacity(0.18), textColor: .primary)
                badgePill(text: profilStudent.grade.name, color: Color.subject.opacity(0.2), textColor: Color.subject)
                
                if profilStudent.needsHelp {
                    badgePill(text: "Besoin d'aide", icon: "exclamationmark.circle.fill", color: .orange, textColor: .white)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    @ViewBuilder
    private var avatarView: some View {
        if let data = profilStudent.photoData, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .frame(width: 120, height: 120)
                .clipShape(Circle())
        } else if !profilStudent.image.isEmpty,
                  FileManager.default.fileExists(atPath: profilStudent.image),
                  let uiImage = UIImage(contentsOfFile: profilStudent.image) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .frame(width: 120, height: 120)
                .clipShape(Circle())
        } else if !profilStudent.image.isEmpty {
            Image(profilStudent.image)
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 140)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 110, height: 110)
                .foregroundStyle(.secondary)
        }
    }
    
    // MARK: - Sections pour les nouveaux élèves issues de NouveauProfilView
    @ViewBuilder
    private var extendedFormSections: some View {
        // 1. Предметы
        sectionCard(title: "Matières suivies", systemImage: "book.closed") {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 95), spacing: 8)], alignment: .leading, spacing: 8) {
                ForEach(resolvedSubjects, id: \.self) { subject in
                    Text(subject.name)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .frame(maxWidth: .infinity)
                        .background(subject.color)
                        .clipShape(Capsule())
                }
            }
        }
        
        // 2. Neuroprofil et particularités
        // MODIF : affiche aussi .goodComprehension depuis indicators pour les nouveaux profils
        let hasGoodComprehension = profilStudent.indicators?.contains(.goodComprehension) == true

        if !resolvedNeuroTags.isEmpty || hasGoodComprehension {
            sectionCard(title: "Profil & particularités", systemImage: "brain.head.profile") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 8)], alignment: .leading, spacing: 8) {
                    // AJOUT : badge vert "Bonne compréhenion"
                    if hasGoodComprehension {
                        HStack(spacing: 6) {
                            Image(systemName: StudentIndicator.goodComprehension.image)
                            Text(StudentIndicator.goodComprehension.name)
                                .lineLimit(1)
                        }
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(StudentIndicator.goodComprehension.color)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    ForEach(resolvedNeuroTags, id: \.self) { tag in
                        HStack(spacing: 6) {
                            Text(tag.name)
                                .lineLimit(1)
                        }
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(tag.color)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
        }
        
        // 3. Adaptations et aménagements en classe
        sectionCard(title: "Dispositifs & aménagements", systemImage: "slider.horizontal.3") {
            VStack(alignment: .leading, spacing: 10) {
                if let quietSpace = profilStudent.quietSpaceAndExtraTime {
                    deviceRow(
                        title: "Espace calme et temps supplémentaire",
                        isActive: quietSpace
                    )
                }
                
                if let voiceSupport = profilStudent.voiceSynthesisAndAudio {
                    deviceRow(
                        title: "Synthèse vocale et supports audio",
                        isActive: voiceSupport
                    )
                }
                
                if let aeshHours = profilStudent.aeshHoursPerWeek {
                    HStack {
                        Label("Accompagnement AESH", systemImage: "person.2.fill")
                            .font(.subheadline)
                        Spacer()
                        Text("\(Int(aeshHours)) h / sem")
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.subject)
                    }
                }
                
                if let fontSize = profilStudent.recommendedFontSize {
                    HStack {
                        Label("Taille de police recommandée", systemImage: "textformat.size")
                            .font(.subheadline)
                        Spacer()
                        Text("\(fontSize) pt")
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.subject)
                    }
                }
            }
        }
        
        // 4. Notes et étiquettes de vigilance
        sectionCard(title: "Notes & vigilance", systemImage: "note.text") {
            VStack(alignment: .leading, spacing: 12) {
                if !profilStudent.note.isEmpty {
                    Text(profilStudent.note)
                        .font(.body)
                        .foregroundStyle(.primary)
                }
                
                if let tags = profilStudent.problemTags, !tags.isEmpty {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 125), spacing: 8)], alignment: .leading, spacing: 8) {
                        ForEach(tags, id: \.self) { tag in
                            Text(tag)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .frame(maxWidth: .infinity)
                                .background(Color.orange.opacity(0.15))
                                .foregroundStyle(.orange)
                                .clipShape(Capsule())
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Sections pour les élèves existants issus de la base de données générale
    @ViewBuilder
    private var legacyDatabaseSections: some View {
        sectionCard(title: "Matière & suivi", systemImage: "book.closed") {
            HStack {
                Text("Matière principale")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(profilStudent.subject.name)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(profilStudent.subject.color)
                    .clipShape(Capsule())
            }
        }
        
        if !profilStudent.note.isEmpty {
            sectionCard(title: "Note pédagogique", systemImage: "note.text") {
                Text(profilStudent.note)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        
        let indicators = profilStudent.indicators ?? []
        let problems = profilStudent.problems ?? nil
        
        if !indicators.isEmpty || problems != nil {
            sectionCard(title: "Indicateurs & particularités", systemImage: "sparkles") {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(indicators, id: \.self) { indicator in
                        HStack(spacing: 8) {
                            Image(systemName: indicator.image)
                            Text(indicator.name)
                        }
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(indicator.color)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    
//                    ForEach(problems, id: \.self) { problem in
                    Text(problems?.name ?? "")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(problems?.color)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
//                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    // MARK: - Composants auxiliaires des cartes
    private func sectionCard<Content: View>(
        title: String,
        systemImage: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: systemImage)
                .font(.headline)
                .foregroundStyle(.primary)
            
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    private func badgePill(text: String, icon: String? = nil, color: Color, textColor: Color) -> some View {
        HStack(spacing: 4) {
            if let icon {
                Image(systemName: icon)
            }
            Text(text)
        }
        .font(.caption.bold())
        .foregroundStyle(textColor)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(color)
        .clipShape(Capsule())
    }
    
    private func deviceRow(title: String, isActive: Bool) -> some View {
        HStack(spacing: 8) {
            Image(systemName: isActive ? "checkmark.circle.fill" : "xmark.circle")
                .foregroundStyle(isActive ? .green : .secondary)
            Text(title)
                .font(.subheadline)
                .foregroundStyle(isActive ? .primary : .secondary)
            Spacer()
            Text(isActive ? "Oui" : "Non")
                .font(.caption.bold())
                .foregroundStyle(isActive ? .green : .secondary)
        }
    }
}

#Preview {
    ProfilStudent(profilStudent: students[0])
}
