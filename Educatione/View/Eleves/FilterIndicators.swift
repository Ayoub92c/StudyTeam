//
//  FilterIndicators.swift
//  Educatione
//
//  Created by apprenant40 on 04/12/2026.
//

import SwiftUI

struct FilterIndicators: View {
    
    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {

                HStack {
                    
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
                    
                    Button(action: {}, label: {
                        
                        Text("Tous (16)")
                        
                    }).buttonStyle(.glass)
                 
            }
                .padding()
        }
    }
}

#Preview {
    FilterIndicators()
}
