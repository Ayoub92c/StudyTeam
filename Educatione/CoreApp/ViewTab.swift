import SwiftUI

struct ViewTab: View {
    var body: some View {
        TabView {
            StudentList()
                .tabItem {
                    Image(systemName: "person.2.fill")
                    Text("Élèves")
                }
            
            Messaging()
                .tabItem {
                    Image(systemName: "envelope.fill")
                    Text("Messages")
                }
            
            PostsView()
                .tabItem {
                    Image(systemName: "lightbulb.fill")
                    Text("Ressources")
            }
            ProfilView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profil")
            }
        }
    }
}

#Preview {
    ViewTab()
}
