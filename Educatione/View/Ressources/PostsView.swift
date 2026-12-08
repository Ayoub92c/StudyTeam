import SwiftUI
import SwiftData

struct PostsView: View {
    @Environment(\.modelContext) var dbContext
    @Query private var postsData: [Posts]
    
    @State private var showModal = false
    @State private var selectedTags: [Tags] = []
    func showSelectedType(tag: Tags) -> Double{
        if selectedTags == [] || selectedTags.contains(tag){
            return 1.0
        } else {
            return 0.4
        }
    }
    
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
                                            selectedTags.remove(at: selectedTags.firstIndex(of: tag)!)
                                        } else {
                                            selectedTags.append(tag)
                                        }
                                    } label: {
                                        Text(tag.name).font(.title3).foregroundStyle(.white)
                                            .bold()
                                            .padding(5)
                                            .background(tag.color.opacity(showSelectedType(tag: tag)))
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
                        ListePostsMultiTags(tagsSelectionnes: selectedTags)
                    }
                    
                }
                Button{
                    showModal.toggle()
                } label:{
                    Image(systemName: "plus").font(.largeTitle)
                }.buttonStyle(.glass).position(x: 350, y: 700)
            }
        }.sheet(isPresented: $showModal) {
            AddPost(dismissModal: $showModal)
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



