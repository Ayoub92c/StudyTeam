//
//  FilterIndicators.swift
//  Educatione
//
//  Created by apprenant40 on 04/12/2026.
//

import SwiftUI
import SwiftData

struct FilterIndicators: View {
    
 var studentProfil : StudentProfil
    
    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {

                HStack {
                    
                    Button(action: {}, label: {
                        
                        Text(studentProfil.problems?.name ?? "")
                        
                    }).buttonStyle(.glass)
                    
                    Button(action: {}, label: {
                        
                        Text("Tous (16)")
                        
                    }).buttonStyle(.glass)
                    
                    Button(action: {}, label: {
                        
                        Text("Tous (16)")
                        
                    }).buttonStyle(.glass)
                    
                    Button(action: {}, label: {
                        
                        Text("Tous (16)")
                        
                    }).buttonStyle(.glass)
                    
                    Button(action: {}, label: {
                        
                        Text("Tous (16)")
                        
                    }).buttonStyle(.glass)
                 
            }
                .padding()
        }
    }
}

#Preview {
    FilterIndicators(studentProfil: students[0])
}
