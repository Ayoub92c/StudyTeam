import SwiftUI
import SwiftData

struct PostsView: View {
    @Environment(\.modelContext) var dbContext
    @Query private var postsData: [Posts]
    
    @State private var showFilters = false
    @State private var showModal = false
    @State private var selectedTags: [Tags] = []
    
    @State var columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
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
                    HStack{
                        Text("Ressources")
                            .font(.largeTitle)
                            .bold().padding(.horizontal)
                        Spacer()
                        Button{
                            showFilters.toggle()
                        }label:{
                            Image(systemName: "slider.horizontal.3").font(.title3)
                        }.buttonStyle(.glass)
                            .padding(10)
                            .popover(isPresented: $showFilters){
                                LazyVGrid(columns: columns, spacing: 10){
                                    
                                    ForEach(Tags.allCases, id: \.self){tag in
                                        HStack{
                                            Spacer()
                                            Button{
                                                if selectedTags.contains(tag) {
                                                    selectedTags.remove(at: selectedTags.firstIndex(of: tag)!)
                                                } else {
                                                    selectedTags.append(tag)
                                                }
                                            } label: {
                                                Text(tag.name).font(.body).foregroundStyle(.white)
                                                    .bold()
                                                
                                            }
                                            Spacer()
                                        }.padding(5)
                                            .background(tag.color.opacity(showSelectedType(tag: tag)))
                                            .clipShape(RoundedRectangle(cornerRadius: 20))
                                    }
                                }.padding()
                                    .frame(width: 300)
                                    .presentationCompactAdaptation(.popover)
                                
                            }
                    }
                    HStack{
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack{
                                
                                ForEach(selectedTags, id: \.self){tag in
                                    Button{
                                        if selectedTags.contains(tag) {
                                            selectedTags.remove(at: selectedTags.firstIndex(of: tag)!)
                                        }
//                                        } else {
//                                            selectedTags.append(tag)
//                                        }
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
                        
                            
                    }.padding(.horizontal)
                    ScrollView(.vertical, showsIndicators: false){
                        ListePostsMultiTags(tagsSelectionnes: selectedTags)
                    }
                    
                }
                Button{
                    showModal.toggle()
                } label:{
                    Image(systemName: "plus").font(.title)
                }.buttonStyle(.glass).position(x: 350, y: 700)
            }
        }.sheet(isPresented: $showModal) {
            AddPost(dismissModal: $showModal)
            }
        }
    }






#Preview {
    PostsView()
}



