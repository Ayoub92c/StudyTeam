import SwiftUI

struct PostsView: View {
    @State var isLiked = false
    @State var isBookmarked = false
    @State var showedPosts = posts
    var body: some View {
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
        }
    }
}

#Preview {
    PostsView()
}

enum tags: String, CaseIterable, Hashable{
    case maths, francais, physique, chimie, anglais, svt, eps, arts, musique, histoire, geographie, espagnol, allemand, chinois, dys, AESH, anxiete, coordination, troubleAttention, troubleOral, TDAH, autisme
    
    var name: String{
        switch self{
        case .maths:
            return "Maths"
        case .francais:
            return "Français"
        case .physique:
            return "Physique"
        case .chimie:
            return "Chimie"
        case .anglais:
            return "Anglais"
        case .svt:
            return "SVT"
        case .eps:
            return "EPS"
        case .arts:
            return "Arts"
        case .musique:
            return "Musique"
        case .histoire:
            return "Histoire"
        case .geographie:
            return "Géographie"
        case .espagnol:
            return "Espagnol"
        case .allemand:
            return "Allemand"
        case .chinois:
            return "Chinois"
        case .dys:
            return "DYS"
        case .AESH:
            return "AESH"
        case .anxiete:
            return "Anxiété"
        case .coordination:
            return "Coordination"
        case .troubleAttention:
            return "Trouble de l'attention"
        case .troubleOral:
            return "Trouble à l'oral"
        case .TDAH:
            return "TDAH"
        case .autisme:
            return "Autisme"
        }
    }
    
    var color: Color{
        switch self{
        case .maths, .francais, .physique, .chimie, .anglais, .svt, .eps, .arts, .musique, .histoire, .geographie, .espagnol, .allemand, .chinois :
            return Color.subject
        case .dys, .AESH, .anxiete, .coordination, .troubleAttention, .troubleOral, .TDAH, .autisme :
            return Color.special
        }
    }
}

struct Posts: Hashable{
    var user: StudentProfil
    var textPost: String
    var datePost: Date
    var titlePost: String
    var tagsPost: [tags]
    var isBookmarked: Bool
    var isLiked: Bool
}

var user1 = StudentProfil(firstName: "Oscar", lastName: "Piastri", age: 25, grade: "Mclaren", role: "Pilote", subject: "Formule1", note: "Podium dernier GP", image: "eleve")

var posts = [
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    Posts(user: user1, textPost: """
          Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
          """, datePost: Date.now, titlePost: "POKEMON ATTRAPEZ", tagsPost: [.maths,.AESH], isBookmarked: false, isLiked: false),
    
]
