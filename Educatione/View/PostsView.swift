import SwiftUI

struct PostsView: View {
    @State var isLiked = false
    @State var isBookmarked = false
    @State var showedPosts = posts
    @State private var showModal = false
    var body: some View {
        NavigationStack{
            ZStack{
                Color(.background)
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    Text("Ressources")
                        .font(.largeTitle)
                        .bold().padding(.horizontal)
                    HStack{
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack{
                                ForEach(tags.allCases, id: \.self){tag in
                                    Button{
                                        //viewModel.filterPokemon(type: type)
                                    } label: {
                                        Text(tag.name).font(.title3).foregroundStyle(.white)
                                            .bold()
                                            .padding(5)
                                            .background(tag.color)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))
                                    }
                                }
                            }
                        }
                        Button{
                            
                        }label:{
                            Image(systemName: "slider.horizontal.3").font(.title3)
                        }.buttonStyle(.glass)
                    }.padding(.horizontal)
                    ScrollView(.vertical, showsIndicators: false){
                        ForEach(showedPosts, id: \.self){post in
                            VStack(alignment: .leading){
                                HStack{
                                    Image("pp").resizable().scaledToFit().frame(width: 40)
                                    //Spacer()
                                    VStack(alignment: .leading){
                                        HStack{
                                            Text("\(post.user.firstName)  \(post.user.lastName)").font(.caption).bold().foregroundStyle(.secondary)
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
                                        //post.isLiked.toggle()
                                        isLiked.toggle()
                                    } label: {
                                        Image(systemName: isLiked ? "heart.fill" : "heart").foregroundStyle(.secondary)
                                    }
                                    Button{
                                        //post.isBookmarked.toggle()
                                        isBookmarked.toggle()
                                    } label: {
                                        Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark").foregroundStyle(.secondary)
                                    }
                                }
                            }.padding().background(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 20)).padding(.horizontal)
                        }
                    }
                    
                    
                    
                }
                Button{
                    showModal.toggle()
                } label:{
                    Image(systemName: "plus").font(.largeTitle)
                }.buttonStyle(.glass).position(x: 320, y: 700)
            }
        }.sheet(isPresented: $showModal) {
            DrinksSelectionFilter(dismissModal: $showModal, showedPosts: $showedPosts)
            }
    }
}

struct DrinksSelectionFilter: View {
    @Binding var dismissModal: Bool
    @Binding var showedPosts: [Posts]
    @State var titre = ""
    @State var contenu = ""
    @State var postTag: [tags] = []
    @State var columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        VStack{
            TextField("Titre du post", text: $titre)
                .padding(5)
                .background(Color.background)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding()
            TextField("Votre contenu", text: $contenu)
                .padding(.bottom, 100)
                .background(Color.background)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding()
            
                LazyVGrid(columns: columns, spacing: 10){
                    ForEach(tags.allCases, id: \.self){tag in
                        VStack {
                            Text(tag.name).font(.default).foregroundStyle(.white)
                                .bold()
                                .padding(5)
                                .background(tag.color.opacity(0.5))
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                        }.onTapGesture{
                            postTag.append(tag)
                        }
                    }
                }.padding(.horizontal)
            Button("Poster") {
                showedPosts.append(Posts(user: user1, textPost: contenu, datePost: Date.now, titlePost: titre, tagsPost: postTag, isBookmarked: false, isLiked: false))
            }
            Button("Fermer") {
                dismissModal.toggle()
            }
        }
    }
}

#Preview {
    PostsView()
}

var user1 = StudentProfil(firstName: "Oscar", lastName: "Piastri", age: 25, grade: "Mclaren", role: "Pilote", subject: "Formule1", note: "Podium dernier GP", image: "eleve")

