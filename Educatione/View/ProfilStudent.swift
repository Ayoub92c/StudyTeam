//
//  ProfilStudent.swift
//  Educatione
//
//  Created by apprenant40 on 03/12/2026.
//

import SwiftUI

struct ProfilStudent: View {
    
    var profilStudent : StudentProfil
    
    var body: some View {
        
        ZStack {
            Color.brown.ignoresSafeArea()
            
            VStack {
                
                Image(profilStudent.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width : 200)
                
                Text("\(profilStudent.firstName) \(profilStudent.lastName)")
                    .bold()
                    .font(.title)
                
                
                
                
                
             
                
                
                
            }
        }
    }
}

#Preview {
    ProfilStudent(profilStudent: students[0])
}
