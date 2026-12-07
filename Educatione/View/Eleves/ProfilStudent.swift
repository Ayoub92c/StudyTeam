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
            Color.background.ignoresSafeArea()
            
            VStack {
                
                Image(profilStudent.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width : 200)
                
                Text("\(profilStudent.firstName) \(profilStudent.lastName)")
                    .bold()
                    .font(.title)
                
                Text(profilStudent.note)
                
                ForEach(profilStudent.indicators!, id: \.self) { students in
                       
                        HStack {
                            Image(systemName: students.image)
                            Text(students.name)
                        }
                        .padding(8)
                        .background(students.color)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .font(.system(size: 12))
                        .bold()
                        .foregroundStyle(.white)
                }
            }
        }
    }
}

#Preview {
    ProfilStudent(profilStudent: students[0])
}
