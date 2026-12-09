// StudentCard.swift

import SwiftUI
import UIKit 

struct StudentCard: View {
    
    var studentCard : StudentProfil
    
    // AJOUT : récupère les tags de neurodiversité dans NouveauProfilView
    private var cardNeuroTags: [Tags] {
        guard let names = studentCard.neuroTagsRaw, !names.isEmpty else { return [] }
        return names.compactMap { name in
            Tags.allCases.first { $0.name == name }
        }
    }
    
    var body: some View {
        
        ZStack {
            
//            Color.brown.ignoresSafeArea()
            
            HStack {
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    HStack(alignment: .top) {
                        HStack {
                            
                            // AJOUT : affichage prioritaire de la photo sélectionnée (photoData / fichier cache) avec repli sur l'image d'origine
                            if let data = studentCard.photoData, let uiImage = UIImage(data: data) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 70, height: 70)
                                    .clipShape(Circle())
                            } else if !studentCard.image.isEmpty,
                                      FileManager.default.fileExists(atPath: studentCard.image),
                                      let uiImage = UIImage(contentsOfFile: studentCard.image) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 70, height: 70)
                                    .clipShape(Circle())
                            } else {
                                Image(studentCard.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width : 70)
                            }
                            
                            VStack(alignment: .leading) {
                                
                                Text("\(studentCard.firstName) \(studentCard.lastName)")
                                        .bold()
                                        .font(.title3)
                               
                                HStack(spacing: 20) {
                                    Text(studentCard.grade.name)
                                    Text(studentCard.subject.name)
                                }
                                .padding(.bottom, 4)
                                Text(studentCard.note)
                                    .font(.system(size : 10))
                                    .foregroundStyle(.gray)
                                    .lineLimit(1) // AJOUT : limite la première ligne de la note sur la carte
                            }
                        }
                        Spacer()
                        
                        // MODIF : remplacement du badge fixe "Test" par l'indicateur d'aide si activé
                        if studentCard.needsHelp {
                            Text("Aide")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .padding(6)
                                .background(.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                    
                    HStack /*4*/ {
                        let hasGoodComprehension = studentCard.indicators?.contains(.goodComprehension) == true

                        // AJOUT : affiche le badge vert "Bonne compréhension" s'il est présent dans indicators
                        if hasGoodComprehension {
                            HStack {
                                Image(systemName: StudentIndicator.goodComprehension.image)
                                Text(StudentIndicator.goodComprehension.name)
                                    .lineLimit(1)
                            }
                            .padding(8)
                            .background(StudentIndicator.goodComprehension.color)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .font(.system(size: 12))
                            .bold()
                            .foregroundStyle(.white)
                        }

                        // MODIF : affiche les vrais tags de neurodiversité si présents, sinon garde les indicators d'origine
                        if !cardNeuroTags.isEmpty {
                            let maxNeuroTags = hasGoodComprehension ? 1 : 2
                            ForEach(cardNeuroTags.prefix(maxNeuroTags), id: \.self) { tag in
                                HStack {
                                    Text(tag.name)
                                        .lineLimit(1)
                                }
                                .padding(8)
                                .background(tag.color)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .font(.system(size: 12))
                                .bold()
                                .foregroundStyle(.white)
                            }

                            if cardNeuroTags.count > maxNeuroTags {
                                Text("+\(cardNeuroTags.count - maxNeuroTags)")
                                    .padding(8)
                                    .background(Color.secondary.opacity(0.25))
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                    .font(.system(size: 12))
                                    .bold()
                                    .foregroundStyle(.primary)
                            }
                        } else {
                            ForEach((studentCard.indicators ?? []).filter { $0 != .goodComprehension }, id: \.self) { students in
                                HStack {
                                    Image(systemName: students.image)
                                    Text(students.name)
                                }
                                .padding(8)
                                .background(students.color)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .font(.system(size: 12))
                                .bold()
                                .foregroundStyle(.white)
                            } //Fin de la boucle
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                    }// FIn de la HStack 4
                }
               
                Spacer()
                
            }
            .padding()
//                .background()
//                .clipShape(RoundedRectangle(cornerRadius: 20))
//                .padding(12)
        }
    }
}

#Preview {
    StudentCard(studentCard: students[0])
}
