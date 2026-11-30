//
//  ViewTab.swift
//  Educatione
//
//  Created by Apprenant 20 on 30/11/2026.
//

import SwiftUI

struct ViewTab: View {
    var body: some View {
        TabView {
            PostsView()
                .tabItem {
                    Image(systemName: "person.2.fill")
                    Text("Élèves")
                }
            
            PostsView()
                .tabItem {
                    Image(systemName: "envelope.fill")
                    Text("Messages")
                }
            
            PostsView()
                .tabItem {
                    Image(systemName: "lightbulb.fill")
                    Text("Ressources")
                }
        }
    }
}

#Preview {
    ViewTab()
}
