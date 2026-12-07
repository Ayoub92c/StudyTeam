import SwiftUI
import SwiftData

struct PostsView: View {
    @Environment(\.modelContext) var dbContext
    @Query private var postsData: [Posts]
    @State private var viewModel = ContentViewModel()
    @State var isLiked = false
    @State var isBookmarked = false
    @State var showedPosts = posts
    @State private var showModal = false
    @State private var selectedTags: Set<Tags> = []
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
                                ForEach(Tags.allCases, id: \.self){tag in
                                    Button{
                                        if selectedTags.contains(tag) {
                                            selectedTags.remove(tag)
                                        } else {
                                            selectedTags.insert(tag)
                                        }
                                        
                                    } label: {
                                        Text(tag.name).font(.title3).foregroundStyle(.white)
                                            .bold()
                                            .padding(5)
                                            .background(tag.color.opacity(viewModel.showSelectedType(tag: tag)))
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
                        ListePostsMultiTags(tagsSelectionnes: Array(selectedTags))
                    }
                    
                    
                    
                }
                Button{
                    showModal.toggle()
                } label:{
                    Image(systemName: "plus").font(.largeTitle)
                }.buttonStyle(.glass).position(x: 350, y: 700)
            }
        }.sheet(isPresented: $showModal) {
            TagsSelectionFilter(dismissModal: $showModal, showedPosts: $showedPosts, selectedTypes: $selectedTags)
            }
    }
}

struct TagsSelectionFilter: View {
    @Environment(\.modelContext) var dbContext
    @Query private var postsData: [Posts]
    @Binding var dismissModal: Bool
    @Binding var showedPosts: [Posts]
    @Binding var selectedTypes: Set<Tags>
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
                                selectedTypes.remove(tag)
                            } else {
                                selectedTypes.insert(tag)
                            }
                        }
                    }
                }.padding(.horizontal)
            Button{
                dbContext.insert(Posts(user: teachers[0], textPost: contenu, datePost: Date.now, titlePost: titre, tagsPost: Array(selectedTypes), isBookmarked: false, isLiked: false))
                showedPosts.append(Posts(user: teachers[0], textPost: contenu, datePost: Date.now, titlePost: titre, tagsPost: Array(selectedTypes), isBookmarked: false, isLiked: false))
            } label:{
                Text("Poster").font(.title3).foregroundStyle(.white)
                    .bold()
                    .padding(7)
                    .background(Color.subject)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            Button{
                dismissModal.toggle()
            }label:{
                Text("Fermer").font(.title3).foregroundStyle(.white)
                    .bold()
                    .padding(7)
                    .background(Color.subject.opacity(0.5))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
    }
}


@Observable
class ContentViewModel {

    var selectedTypes: Set<Tags> = []
    var showedPosts: [Posts] = posts
    private var filteredPosts: [Posts] = []
    
    func filterPosts(tag: Tags){
        if selectedTypes.contains(tag) {
            selectedTypes.remove(tag)
        } else {
            selectedTypes.insert(tag)
        }
        
        if selectedTypes.isEmpty {
            filteredPosts = posts
        } else {
            filteredPosts.removeAll()
            filteredPosts = posts.filter { post in
                        selectedTypes.isEmpty ||
                selectedTypes.allSatisfy{ post.tagsPost.contains($0) }
                    }

        }
        showedPosts = filteredPosts

        print(selectedTypes)
    }
    
    func showSelectedType(tag: Tags) -> Double{
        if selectedTypes == [] || selectedTypes.contains(tag){
            return 1.0
        } else {
            return 0.4
        }
    }
    
}

struct ListePostsMultiTags: View {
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
            ForEach(tousLesPosts, id: \.self){post in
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
                            //post.isBookmarked.toggle()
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

#Preview {
    PostsView()
}



