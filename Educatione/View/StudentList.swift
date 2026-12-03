import SwiftUI

struct StudentList: View {
    
    var body: some View {
      
        NavigationStack {
            
            ZStack {
                
                Color.brown.ignoresSafeArea()
                
                VStack {
                    
                    ScrollView(.horizontal, showsIndicators: false) {

                            HStack {
                                Button(action: {}, label: {
                                    
                                    Text("Tous (16)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                
                                Button(action: {}, label: {
                                    
                                    Text("HPI (1)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).padding(10)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))

                        }
                        .padding()
                    }
                    
                    ScrollView (.vertical, showsIndicators: false) {
                        
                        LazyVStack {
                            
                            ForEach(students, id: \.self) { students in
                                NavigationLink (destination: ProfilStudent(profilStudent: students), label: {
                                    
                                    StudentCard(studentCard: students)
                                })
                               
                            }
                           
                          
                        }

                    }
                }
            }.navigationTitle("Mes Élèves")
        }
    }
}

#Preview {
    StudentList()
}
