// StudentList.swift

import SwiftUI
import _SwiftData_SwiftUI

struct StudentList: View {
    
    @State var search: String = ""
    
    @Query var statut: [StudentProfil]
    @Environment(\.modelContext) private var modelContext
    
    var filteredUsers: [StudentProfil] {
        if search.isEmpty {
            return statut
        } else {
            return statut.filter {
                "\($0.firstName) \($0.lastName)"
                    .localizedCaseInsensitiveContains(search)
            }
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color.background.ignoresSafeArea()
                
                VStack {
                    
                    HStack {
                        
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                        
                        TextField("Rechercher", text: $search)
                        
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(Capsule())
                    .padding(.horizontal)
                    
                    FilterIndicators(studentProfil: students[0])
                    
                    ScrollView (.vertical, showsIndicators: false) {
                        
                        VStack {
                            
                            ForEach(filteredUsers, id: \.persistentModelID) { students in
                                NavigationLink (destination: ProfilStudent(profilStudent: students), label: {
                                    
                                    StudentCard(studentCard: students).glassEffect(.regular.interactive(), in: .textInputBorder).padding()
                                })
                            }
                        }
                    }
                }
            }.navigationTitle("Mes Élèves")
            .navigationBarItems(trailing: NavigationLink(destination: NouveauProfilView(), label: {
                Image(systemName: "plus")
            }))
        }// Fin de la NavigationStack
    }
}

#Preview {
    StudentList()
}
