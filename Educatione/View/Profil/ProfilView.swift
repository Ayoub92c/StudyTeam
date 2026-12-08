//
//  ProfilView.swift
//  Educatione
//
//  Created by Apprenant 20 on 08/12/2026.
//

import SwiftUI

struct ProfilView: View {
    @State var userProfil = teachers[0]
    var body: some View {
        ZStack{
            Color(.background)
                .ignoresSafeArea()
            VStack{
                    Image(userProfil.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width : 200)
                    
                    Text("\(userProfil.firstName) \(userProfil.lastName)")
                        .bold()
                        .font(.title)
            }
        }
    }
}

#Preview {
    ProfilView()
}
