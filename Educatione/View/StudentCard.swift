//
//  StudentCard.swift
//  Educatione
//
//  Created by apprenant40 on 30/11/2026.
//

import SwiftUI

struct StudentCard: View {
    var body: some View {
        
        VStack (alignment: .leading, spacing: 20) {
            
            HStack {
                
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width : 50)
                
                VStack(alignment: .leading) {
                    
                    Text("Stéphanie Hulo")
                        .bold()
                        .font(.title3)
                    
                    HStack(spacing: 20) {
                        
                        Text("4ème C")
                        
                        Text("Anglais")
                    }
                    .padding(.bottom, 4)
                    
                    
                    Text("Description, Description, Description, Description, Description, Description, Description, Description")
                        .font(.system(size : 10))
                        .foregroundStyle(.gray)
                }
            }
            
            HStack {
                HStack {
                    
                    Image(systemName: "brain.head.profile")
                    
                    Text("Soucis de mémorisation")
                    
                }
                .padding(8)
                .background(.orange)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .font(.system(size: 12))
                .bold()
                .foregroundStyle(.white)
                
                HStack {
                    
                    Image(systemName: "checkmark")
                    
                    Text("Bonne Compréhension")
                    
                }
                .padding(8)
                .background(.green)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .font(.system(size: 11))
                .bold()
                .foregroundStyle(.white)
            }
        }
        .padding()
        .background()
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(10)
    }
}

#Preview {
    StudentCard()
}
