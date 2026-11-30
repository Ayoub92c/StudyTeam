import SwiftUI

struct Messagerie: View {
    @State private var search = ""
    var body: some View {
        NavigationStack{
            VStack{
                Text("Messagerie")
                    .font(.largeTitle)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                
                HStack {
                    Image(systemName: "magnifyingglass")
                    
                    TextField("Search", text: $search)
                    
                    Image(systemName: "mic")
                }
                .padding()
                .background(.white)
                .clipShape(Capsule())
            }
            
            Spacer()
            
            ScrollView {
                VStack(spacing: 15) {
                    HStack(spacing: 12) {
                        
                        // PHOTO
                        Image("pp")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 65, height: 65)
                            .clipShape(Circle())
                            .overlay(alignment: .bottomTrailing) {
                                Circle()
                                    .fill(.green)
                                    .frame(width: 13, height: 13)
                            }
                        
                        // NOM ET ROLE
                        VStack(alignment: .leading) {
                            // name user
                            Text("Nom Prénom")
                                .font(.title2)
                                .bold()
                            // role
                            Text("éléve ou prof ")
                        }
                        Spacer()
                        // TELEPHONE
                        Button {
                            // Appel à ajouter
                        } label: {
                            Image(systemName: "phone")
                                .font(.title2)
                                .foregroundStyle(.blue)
                        }
                        
                        // Info
                        NavigationLink {
                            msgPrivate()
                                // message privrer
                            } label: {
                                Image(systemName: "message")
                                    .font(.title2)
                                    .foregroundStyle(.blue)
                            }
                        
                        
                    }
                }
                .padding()
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 35))
            }
            

            
            // NavigationStack
        }
        // body
    }
}
#Preview {
    Messagerie()
}
