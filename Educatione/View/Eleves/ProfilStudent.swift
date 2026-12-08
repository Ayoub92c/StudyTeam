//
//  ProfilStudent.swift
//  Educatione
//
//  Created by apprenant40 on 03/12/2026.
//

import SwiftUI
import SwiftData

struct ProfilStudent: View {
    
    @State var isConfirmationShown: Bool = false
    var profilStudent : StudentProfil
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    
    private func supprimerProfil() {
           modelContext.delete(profilStudent)
           dismiss()
       }
    
    var body: some View {
        
        ZStack {
            Color.background.ignoresSafeArea()
            
            VStack {
                
                Image(profilStudent.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width : 200)
                
                Text("\(profilStudent.firstName) \(profilStudent.lastName)")
                    .bold()
                    .font(.title)
                
                Text(profilStudent.note)
                
                ForEach(profilStudent.indicators ?? [], id: \.self) { students in
                       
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
                }
            }
        }
        .toolbar {
            ToolbarOverflowMenu(content: {
                
                Button(action: {
                    
                  
                    
                }, label: {
                    
                Text("Modifier")
                    
                }).buttonStyle(.glass)
                
                Button(role: .destructive, action: {
                    
                    isConfirmationShown = true
                    
                }, label: {
                    
                Text("Supprimer")
                    
                }).buttonStyle(.glass)
                
            })
        } .alert("Êtes-vous sûr de vouloir supprimer ce profil ?",
             isPresented: $isConfirmationShown
        ) {
            Button("Supprimer", role: .destructive) {
                withAnimation {
                   supprimerProfil()
                }
            }
            Button("Annuler", role: .cancel) { }
        }
    }
}

#Preview {
    ProfilStudent(profilStudent: students[0])
}
