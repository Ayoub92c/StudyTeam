//
//  ListPostView.swift
//  Educatione
//
//  Created by Apprenant 20 on 08/12/2026.
//

import Foundation
import SwiftUI
import SwiftData

struct ListePostsMultiTags: View {
    @Environment(\.modelContext) var dbContext
    @Query(sort: \Posts.datePost) private var tousLesPosts: [Posts]
    let tagsSelectionnes: [Tags]
    
    // Filtrage dynamique en mémoire
    private var postsFiltres: [Posts] {
        guard !tagsSelectionnes.isEmpty else { return tousLesPosts }
        
        return tousLesPosts.filter { post in
            Set(tagsSelectionnes).isSubset(of: post.tagsPost)
        }
    }
    
    var body: some View {
            ForEach(postsFiltres, id: \.self){post in
                VStack(alignment: .leading){
                    HStack{
                        Image(post.user!.image).resizable().scaledToFit().frame(width: 40)
                        VStack(alignment: .leading){
                            HStack{
                                Text("\(post.user!.firstName) \(post.user!.lastName)").font(.caption).bold().foregroundStyle(.secondary)
                                Spacer()
                                Text(post.datePost, format: .dateTime.day().month(.wide).year()).foregroundStyle(.secondary).font(.caption)
                                
                            }
                            Text(post.titlePost).bold()
                        }
                    }
                    Text(.init(post.textPost)).font(.body)
                        .fontWeight(.medium)
                        .lineSpacing(4)
                        .foregroundStyle(.secondary)
                    HStack{
                        ForEach(post.tagsPost, id: \.self){tag in
                            Text(tag.name).font(.caption).foregroundStyle(tag.color)
                                .bold()
                                .padding(7)
                                .background(tag.color.opacity(0.5))
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                        Spacer()
                        Button{
                            post.isLiked.toggle()
                        } label: {
                            Image(systemName: post.isLiked ? "heart.fill" : "heart").foregroundStyle(.secondary)
                        }
                        Button{
                            post.isBookmarked.toggle()
                        } label: {
                            Image(systemName: post.isBookmarked ? "bookmark.fill" : "bookmark").foregroundStyle(.secondary)
                        }
                    }
                }.padding().background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20)).padding(.horizontal)
        }
    }
}
