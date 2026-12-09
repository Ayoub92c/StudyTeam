
//NouveauProfilView.swift


import SwiftUI
import SwiftData
import PhotosUI

struct NouveauProfilView: View {
    private let initialStudent: StudentProfil?
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var draft = NewProfileFormDraft()
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    @State private var showValidationAlert = false
    @State private var validationMessage = ""
    @State var showSavedBanner = false
    @State private var createdStudent: StudentProfil? = nil
    @State private var savedBannerText = "Fiche élève enregistrée"
    @FocusState private var isNoteFocused: Bool //supprimer le focus dans saveProfile() avant l'enregistrement ; pour mettre à jour les notes
    
    init(student: StudentProfil? = nil) {
            self.initialStudent = student
            if let student {
                _draft = State(initialValue: NewProfileFormDraft(student: student))
                _createdStudent = State(initialValue: student)
            }
        }
    
    private let fontSizes = [14, 16, 18, 20]
    
    // En ajoutant `: CaseIterable` à l'enum `Grades` dans Data.swift, on peut remplacer par `Grades.allCases.map(\.name)`.
    private var availableGrades: [String] {
        [
            Grades.sixieme.name,
            Grades.cinquieme.name,
            Grades.quatriemeC.name,
            Grades.troisieme.name,
            Grades.second.name,
            Grades.premiere.name,
            Grades.terminale.name
        ]
    }
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            
            Text(createdStudent == nil ? "Nouveau profil" : "Modifier le profil") // si on fait modif
                .font(.largeTitle.bold())
                .foregroundStyle(Color.primary)
                .padding(.horizontal, 16)
                .padding(.top, 8)

            HStack {

                Spacer()

                Button {
                    saveProfile()
                } label: {
                    Text(createdStudent == nil ? "Créer" : "Enregistrer")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(Color("subjectColor"))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 6)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    identitySection
                    subjectsSection
                    neurodiversitySection
                    dispositifsSection
                    notesAndFooterSection
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
        }
    //        .onAppear {
    //                    guard !didInitializeFromStudent, let student = initialStudent else { return }
    //                    didInitializeFromStudent = true
    //                    draft = NewProfileFormDraft(student: student)
    //                    createdStudent = student
    //                }
        
        .background(Color("backgroundColor").ignoresSafeArea())
        .alert("Champs incomplets", isPresented: $showValidationAlert) {
                Button("OK", role: .cancel) {}
        } message: {
            Text(validationMessage)
        }
        
        
        .overlay(alignment: .bottom) {
            if showSavedBanner {
               // Text("Fiche élève enregistrée")
                Text(savedBannerText)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Capsule().fill(Color.black.opacity(0.85)))
                    .padding(.bottom, 16)
            }
        }
    }
    
    // MARK: - 1. Identité de l'élève
    
    private var identitySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader("IDENTITÉ DE L'ÉLÈVE")
            
            cardContainer {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(spacing: 8) {
                        PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                            ZStack(alignment: .bottomTrailing) {
                                if let data = draft.photoData,
                                   let uiImage = UIImage(data: data) {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 84, height: 84)
                                        .clipShape(Circle())
                                } else {
                                    Circle()
                                        .fill(Color("fileTypeColor").opacity(0.30))
                                        .frame(width: 84, height: 84)
                                }
                                
                                Image(systemName: "camera.fill")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.white)
                                    .padding(7)
                                    .background(Circle().fill(Color("fileTypeColor")))
                            }
                        }
                        
                        PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                            Text(draft.photoData != nil ? "Modifier la photo" : "Ajouter une photo")
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(Color("subjectColor"))
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .onChange(of: selectedPhotoItem) { _, newItem in
                        Task {
                            if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                draft.photoData = data
                            }
                        }
                    }
                    
                    fieldLabel("PRÉNOM")
                    TextField("prénom...", text: $draft.firstName)
                        .padding(12)
                        .background(inputBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    fieldLabel("NOM")
                    TextField("nom...", text: $draft.lastName)
                        .padding(12)
                        .background(inputBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    fieldLabel("CLASSE & COHORTE")
                    Menu {
                        ForEach(availableGrades, id: \.self) { item in
                            Button {
                                switch item {
                                case Grades.sixieme.name: draft.grade = .sixieme
                                case Grades.cinquieme.name: draft.grade = .cinquieme
                                case Grades.quatriemeC.name: draft.grade = .quatriemeC
                                case Grades.troisieme.name: draft.grade = .troisieme
                                case Grades.second.name: draft.grade = .second
                                case Grades.premiere.name: draft.grade = .premiere
                                case Grades.terminale.name: draft.grade = .terminale
                                default: break
                                }
                            } label: {
                                if draft.grade.name == item {
                                    Label(item, systemImage: "checkmark")
                                } else {
                                    Text(item)
                                }
                            }
                        }
                    } label: {
                        HStack {
                            Text(draft.grade.name)
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(Color.accentColor)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 12)
                        .background(inputBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
    }
    
    // MARK: - 2. Matières avec aménagements requis
    
    private var subjectsSection: some View {
        let subjects = Subject.allCases.filter { $0.color == Color.subject }
        
        return VStack(alignment: .leading, spacing: 10) {
            sectionHeader("MATIÈRES AVEC AMÉNAGEMENTS REQUIS")
            
            cardContainer {
                VStack(spacing: 0) {
                    ForEach(Array(subjects.enumerated()), id: \.element) { index, subjectTag in
                        let isSelected = draft.selectedSubjects.contains(subjectTag)
                        
                        Button {
                            toggleSelection(subjectTag, in: &draft.selectedSubjects)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: iconForSubject(subjectTag))
                                    .foregroundStyle(.secondary)
                                    .frame(width: 22)
                                
                                Text(subjectTag.name)
                                    .font(.subheadline)
                                    .foregroundStyle(.primary)
                                    .multilineTextAlignment(.leading)
                                
                                Spacer()
                                
                                Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                                    .font(.title3)
                                    .foregroundStyle(isSelected ? Color("subjectColor") : Color.gray.opacity(0.4))
                            }
                            .padding(.vertical, 10)
                        }
                        .buttonStyle(.plain)
                        
                        if index < subjects.count - 1 {
                            Divider()
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - 3. Profil neurodiversity & particularités
    
    private var neurodiversitySection: some View {
        let neuroProfiles = Tags.allCases.filter { $0.color == Color.special }
        return  VStack(alignment: .leading, spacing: 10) {
            HStack {
                sectionHeader("PROFIL NEURODIVERSITY & PARTICULARITÉS")
                Spacer()
                Text("Sélectionnez les profils validés")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            
            cardContainer {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                    ForEach(neuroProfiles, id: \.self) { profileTag in
                        let isSelected = draft.selectedNeuroProfiles.contains(profileTag)
                        
                        Button {
                            toggleSelection(profileTag, in: &draft.selectedNeuroProfiles)
                        } label: {
                            HStack(spacing: 4) {
                                if isSelected {
                                    Image(systemName: "checkmark")
                                        .font(.caption.weight(.bold))
                                }
                                Text(profileTag.name)
                                    .font(.caption.weight(.medium))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.8)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 8)
                            .background(
                                isSelected
                                ? profileTag.color
                                : Color(("backgroundColor"))
                            )
                            .foregroundStyle(
                                isSelected
                                ? .white
                                : .primary
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // AJOUT : bouton "Bonne compréhension" (vert si sélectionné) dans la case vide de la grille
                    let isGoodComprehension = draft.hasGoodComprehension
                    Button {
                        draft.hasGoodComprehension.toggle()
                    } label: {
                        HStack(spacing: 4) {
                            if isGoodComprehension {
                                Image(systemName: "checkmark")
                                    .font(.caption.weight(.bold))
                            }
                            Text(StudentIndicator.goodComprehension.name)
                                .font(.caption.weight(.medium))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 8)
                        .background(isGoodComprehension ? Color.green : Color(("backgroundColor")))
                        .foregroundStyle(isGoodComprehension ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    // MARK: - 4. Dispositifs et aménagements en classe
    
    private var dispositifsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionHeader("DISPOSITIFS ET AMÉNAGEMENTS EN CLASSE")
            
            cardContainer {
                VStack(alignment: .leading, spacing: 14) {
                    Toggle(isOn: $draft.quietSpaceAndExtraTime) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Espace calme & Tiers-temps")
                                .font(.subheadline.weight(.semibold))
                            Text("Autoriser les examens au calme avec temps majoré")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .tint(Color("fileTypeColor"))
                    
                    Divider()
                    
                    Toggle(isOn: $draft.voiceSynthesisAndAudio) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Synthèse vocale & supports audio")
                                .font(.subheadline.weight(.semibold))
                            Text("Casque antibruit et lecture audio de consignes")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .tint(Color("fileTypeColor"))
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Accompagnement AESH")
                                .font(.subheadline.weight(.semibold))
                            Spacer()
                            Text("\(Int(draft.aeshHoursPerWeek))h / semaine")
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color("subjectColor").opacity(0.18))
                                .foregroundStyle(Color("subjectColor"))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                        
                        Slider(value: $draft.aeshHoursPerWeek, in: 0...24, step: 1)
                            .tint(Color(red: 0.20, green: 0.48, blue: 0.78))
                        
                        HStack {
                            Text("0h (Autonome)")
                            Spacer()
                            Text("8h (Mi-temps)")
                            Spacer()
                            Text("16h+ (Temps plein)")
                        }
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    }
                    
                    Divider()
                    
                    HStack {
                        Text("Taille de police recommandée")
                            .font(.subheadline.weight(.semibold))
                        Spacer()
                        Picker("Taille de police", selection: $draft.recommendedFontSize) {
                            ForEach(fontSizes, id: \.self) { size in
                                Text("\(size) pt").tag(size)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }
            }
        }
    }
    
    // MARK: - 5. Notes & bouton de création
    
    private var notesAndFooterSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader("NOTES")
            
            cardContainer {
                VStack(alignment: .leading, spacing: 12) {
                    TextEditor(text: $draft.note)
                        .focused($isNoteFocused) //// Gère le focus pour valider la saisie avant l'enregistremen
                        .frame(minHeight: 110)
                        .padding(8)
                        .scrollContentBackground(.hidden)
                        .background(inputBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    // List Tags de vigilance
                    Menu {
                        ForEach(NewProfileFormDraft.presetProblemTags, id: \.self) { tag in
                            let isAlreadyAdded = draft.problemTags.contains(tag)
                            Button {
                                draft.addTag(tag)
                            } label: {
                                if isAlreadyAdded {
                                    Label(tag, systemImage: "checkmark")
                                } else {
                                    Text(tag)
                                }
                            }
                        }
                    } label: {
                        HStack {
                            Image(systemName: "tag")
                                .foregroundStyle(Color("fileTypeColor"))
                            Text("Tags de vigilance")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 9)
                        .background(inputBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    
                    // Nouveau tag (20 caractères + bouton ajouter)
                    HStack(spacing: 8) {
                        TextField("Nouveau tag (20 caractères)", text: $draft.customTagInput)
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 7)
                            .background(inputBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .onChange(of: draft.customTagInput) { _, newValue in
                                if newValue.count > NewProfileFormDraft.maxTagLength {
                                    draft.customTagInput = String(newValue.prefix(NewProfileFormDraft.maxTagLength))
                                }
                            }
                            .onSubmit {
                                draft.addCustomTag()
                            }
                        
                        Button("ajouter") {
                            draft.addCustomTag()
                        }
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(Color("fileTypeColor"))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    
                    // Tags ajoutés + suppression
                    if !draft.problemTags.isEmpty {
                        TagFlowLayout(spacing: 8) {
                            ForEach(draft.problemTags, id: \.self) { tag in
                                HStack(spacing: 6) {
                                    Text(tag)
                                        .font(.caption.weight(.medium))
                                    
                                    Button {
                                        draft.removeTag(tag)
                                    } label: {
                                        Image(systemName: "xmark.circle.fill")
                                            .font(.caption2)
                                    }
                                    .buttonStyle(.plain)
                                }
                                .foregroundStyle(Color("subjectColor"))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color("subjectColor").opacity(0.25))
                                .clipShape(Capsule())
                            }
                        }
                    }
                }
            }
            
            cardContainer {
                Toggle(isOn: $draft.needsHelp) {
                    HStack(spacing: 8) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundStyle(.red)
                        Text("Besoin d'aide")
                            .font(.subheadline.weight(.semibold))
                    }
                }
                .tint(Color("fileTypeColor"))
            }
            
            Button {
                saveProfile()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: createdStudent == nil ? "person.badge.plus" : "checkmark.circle")
                    Text(createdStudent == nil ? "Créer la fiche élève" : "Enregistrer les modifications")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .foregroundStyle(.white)
                .background(Color("subjectColor"))
                .clipShape(Capsule())
            }
            
            Text("Conforme RGPD Éducation Nationale & Secret Professionnel Partagé")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
        }
    }
    
    // MARK: - Helpers & SwiftData Save
    
    private var inputBackground: Color {
        Color("backgroundColor")
    }
    
    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.caption.weight(.bold))
            .foregroundStyle(.secondary)
    }
    
    private func fieldLabel(_ title: String) -> some View {
        Text(title)
            .font(.caption2.weight(.semibold))
            .foregroundStyle(.secondary)
    }
    
    private func cardContainer<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white.opacity(0.85))
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    //ajoute un élément à la sélection s'il n'y est pas, ou le retire s'il est déjà sélectionné
    private func toggleSelection<T: Hashable>(_ item: T, in set: inout Set<T>) {
        if set.contains(item) {
            set.remove(item)
        } else {
            set.insert(item)
        }
    }
    
    // chaque matière à son icône
    private func iconForSubject(_ subject: Subject) -> String {
        switch subject {
        case .maths: return "function"
        case .physique: return "atom"
        case .chimie: return "flask"
        case .histoire, .geographie: return "globe.europe.africa"
        case .svt: return "leaf"
        case .francais: return "text.book.closed"
        case .anglais, .espagnol, .allemand, .chinois: return "bubble.left.and.bubble.right"
        case .eps: return "figure.run"
        case .arts: return "paintpalette"
        case .musique: return "music.note"
        }
    }
    
    // dispose les tags horizontalement et passe automatiquement à la ligne suivante lorsque la largeur est dépassée
    private struct TagFlowLayout: Layout {
        var spacing: CGFloat = 8
        
       
    //calcule la largeur/hauteur totales pour afficher tous les tags (+retours à la ligne)
        func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
            let maxWidth = proposal.width ?? .infinity
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var rowHeight: CGFloat = 0
            var maxUsedWidth: CGFloat = 0
            
            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)
                if currentX > 0 && currentX + size.width > maxWidth {
                    currentX = 0
                    currentY += rowHeight + spacing
                    rowHeight = 0
                }
                currentX += size.width + spacing
                rowHeight = max(rowHeight, size.height)
                maxUsedWidth = max(maxUsedWidth, min(currentX - spacing, maxWidth))
            }
            
            return CGSize(
                width: proposal.width ?? maxUsedWidth,
                height: currentY + rowHeight
            )
        }
        
        
    // positionne tag aux coordonnées ligne par ligne
        func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
            var currentX = bounds.minX
            var currentY = bounds.minY
            var rowHeight: CGFloat = 0
            
            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)
                if currentX > bounds.minX && currentX + size.width > bounds.maxX {
                    currentX = bounds.minX
                    currentY += rowHeight + spacing
                    rowHeight = 0
                }
                subview.place(
                    at: CGPoint(x: currentX, y: currentY),
                    proposal: ProposedViewSize(width: size.width, height: size.height)
                )
                currentX += size.width + spacing
                rowHeight = max(rowHeight, size.height)
            }
        }
    }
    
    
    //valide que le prénom/nom sont renseignés. Crée StudentProfil et l'insère dans modelContext lors du premier enregistrement (ou met à jour la fiche existante si modification). Bannière de confirmation sans fermer l'écran
    
    private func saveProfile() {
        isNoteFocused = false
        let trimmedFirst = draft.firstName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedLast = draft.lastName.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmedFirst.isEmpty || trimmedLast.isEmpty {
            validationMessage = "Veuillez renseigner au moins le prénom et le nom de l'élève avant de créer la fiche."
            showValidationAlert = true
            return
        }
        
        draft.firstName = trimmedFirst
        draft.lastName = trimmedLast

        
        if let existingStudent = createdStudent {
                    draft.apply(to: existingStudent)
                    try? modelContext.save()
                    savedBannerText = "Modifications enregistrées"
                } else {
                    let newStudent = draft.makeStudentProfil()
                    modelContext.insert(newStudent)
                    try? modelContext.save()
                    createdStudent = newStudent
                    savedBannerText = "Fiche élève enregistrée"
                }
        
        withAnimation {
            showSavedBanner = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showSavedBanner = false
            }
        }
    }
}

    
    #Preview {
        NouveauProfilView()
            .modelContainer(for: StudentProfil.self, inMemory: true)
    }


