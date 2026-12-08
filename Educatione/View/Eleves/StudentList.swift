import SwiftUI
import _SwiftData_SwiftUI

struct StudentList: View {
    
   @State var search: String = ""
    
  @Query var statut: [StudentProfil] 
    @Environment(\.modelContext) private var modelContext
//    @Query private var students: [StudentProfil]
    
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
                    
                  FilterIndicators()
                    
                    ScrollView (.vertical, showsIndicators: false) {
                        
                        LazyVStack {
                            
                            ForEach(filteredUsers, id: \.self) { students in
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
