//
//  ProfilView.swift
//  Educatione
//
//  Created by Apprenant 20 on 08/12/2026.
//

import SwiftUI
import SwiftData

struct ProfilView: View {
    @Environment(\.modelContext) var dbContext
    @State var isConfirmationShown : Bool = false
    @Query(sort: \Posts.datePost) private var tousLesPosts: [Posts]
    @Query private var userProfil: [TeacherAssistantProfil]
    @Query var statut: [StudentProfil]
    @State var showBookmarkedPosts = false
    @State var showUserPost = false
    private var postsBookmarked: [Posts] {
        return tousLesPosts.filter { post in
            post.isBookmarked
        }
    }
    private var postsFromUser: [Posts] {
        guard let currentUser = userProfil.first else {
                return []
            }
            
            return tousLesPosts.filter { post in
                post.user == currentUser
            }
    }
    private var currentUser: TeacherAssistantProfil{
        if userProfil.isEmpty {
            return teachers[0]
        }
        return userProfil.first!
    }
    
    var body: some View {
        ZStack{
            Color(.background)
                .ignoresSafeArea()
            ScrollView(.vertical, showsIndicators: false){
                VStack{
                    Image(currentUser.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width : 100)
                    
                    Text("\(currentUser.firstName) \(currentUser.lastName)")
                        .bold()
                        .font(.title)
                    Text(currentUser.role.name)
                        .font(.title3)
                    Text("Élèves à charge : \(statut.count)")
                        .bold()
                        .padding(5)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    if !postsBookmarked.isEmpty{
                        Button{
                            showBookmarkedPosts.toggle()
                        } label: {
                            HStack{
                                Text("Mes Signets")
                                    .bold()
                                    .font(.title3)
                                Spacer()
                                Image(systemName: showBookmarkedPosts ? "chevron.down" : "chevron.right")
                            }
                            .padding(.horizontal)
                        }
                        Divider().padding(.horizontal)
                        if showBookmarkedPosts{
                            ScrollView(.vertical, showsIndicators: false){
                                VStack{
                                    ForEach(postsBookmarked, id: \.self){post in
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
                                            Text(post.textPost).font(.body)
                                                .fontWeight(.medium)
                                                .lineSpacing(4)
                                                .foregroundStyle(.secondary)
                                                .frame(maxWidth: 200, maxHeight: 200)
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
                        }
                    }
                    if !postsFromUser.isEmpty{
                        Button{
                            showUserPost.toggle()
                        } label: {
                            HStack{
                                Text("Mes posts")
                                    .bold()
                                    .font(.title3)
                                Spacer()
                                Image(systemName: showUserPost ? "chevron.down" : "chevron.right")
                            }
                            .padding(.horizontal)
                        }
                        Divider().padding(.horizontal)
                        if showUserPost{
                            ScrollView(.vertical, showsIndicators: false){
                                VStack{
                                    ForEach(postsFromUser, id: \.self){post in
                                        VStack(alignment: .leading){
                                            HStack{
                                                Text(post.titlePost).bold()
                                                Spacer()
                                                Button{
                                                    dbContext.delete(post)
                                                } label: {
                                                    Image(systemName: "xmark")
                                                }
                                            }
                                            Text(post.textPost).font(.body)
                                                .fontWeight(.medium)
                                                .lineSpacing(4)
                                                .foregroundStyle(.secondary)
                                                .frame(maxWidth: 200, maxHeight: 200)
                                            HStack{
                                                ForEach(post.tagsPost, id: \.self){tag in
                                                    Text(tag.name).font(.caption).foregroundStyle(tag.color)
                                                        .bold()
                                                        .padding(7)
                                                        .background(tag.color.opacity(0.5))
                                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                                }
                                                Spacer()
                                                Text(post.datePost, format: .dateTime.day().month(.wide).year()).foregroundStyle(.secondary).font(.caption)
                                            }
                                        }.padding().background(.white)
                                            .clipShape(RoundedRectangle(cornerRadius: 20)).padding(.horizontal)
                                    }
                                }
                            }
                        }
                    }
                    
                }
            }
        }
    }
}

#Preview {
    ProfilView()
}
