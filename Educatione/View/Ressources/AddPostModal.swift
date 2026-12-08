//
//  AddPostModal.swift
//  Educatione
//
//  Created by Apprenant 20 on 07/12/2026.
//

import Foundation
import SwiftUI
import SwiftData

struct AddPost: View {
    @Environment(\.modelContext) var dbContext
    @Query private var postsData: [Posts]
    
    @Binding var dismissModal: Bool
    
    @State var selectedTypes: [Tags] = []
    @State var titre = ""
    @State var contenu = ""
    
    @State var columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    func showSelectedType(tag: Tags) -> Double{
        if selectedTypes == [] || selectedTypes.contains(tag){
            return 1.0
        } else {
            return 0.4
        }
    }
    
    var body: some View {
        VStack{
            TextField(" Titre du post", text: $titre)
                .padding(5)
                .background(Color.background)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .padding(.horizontal)
            TextField(" Votre contenu", text: $contenu)
                .padding(.bottom, 100)
                .background(Color.background)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .padding(.horizontal)
            
            LazyVGrid(columns: columns, spacing: 10){
                ForEach(Tags.allCases, id: \.self){tag in
                    VStack {
                        Text(tag.name).font(.default).foregroundStyle(.white)
                            .bold()
                            .padding(7)
                            .background(tag.color.opacity(showSelectedType(tag: tag)))
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }.onTapGesture{
                        if selectedTypes.contains(tag) {
                            selectedTypes.remove(at: selectedTypes.firstIndex(of: tag)!)
                        } else {
                            selectedTypes.append(tag)
                        }
                    }
                }
            }.padding(.horizontal)
            Button{
                dbContext.insert(Posts(user: teachers[0], textPost: contenu, datePost: Date.now, titlePost: titre, tagsPost: Array(selectedTypes), isBookmarked: false, isLiked: false))
                dismissModal.toggle()
            } label:{
                Text("Poster").font(.title3).foregroundStyle(.white)
                    .bold()
                    .padding(7)
                    .background(Color.subject)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            Button{
                dismissModal.toggle()
            } label:{
                Text("Fermer").font(.title3).foregroundStyle(.white)
                    .bold()
                    .padding(7)
                    .background(Color.subject.opacity(0.5))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
    }
}
