//
//  PostsView.swift
//  Educatione
//
//  Created by Apprenant 20 on 30/11/2026.
//

import SwiftUI

struct PostsView: View {
    var body: some View {
        ZStack{
            Color(.background)
                .ignoresSafeArea()
            VStack{
                Text("Ressources")
                    .font(.largeTitle)
                    .bold()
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
                
            }
        }
    }
}

#Preview {
    PostsView()
}

enum tags: String, CaseIterable{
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
