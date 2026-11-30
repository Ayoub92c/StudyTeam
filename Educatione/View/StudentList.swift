//
//  StudentList.swift
//  Educatione
//
//  Created by apprenant40 on 30/11/2026.
//

import SwiftUI

struct StudentList: View {
    var body: some View {
      
        NavigationStack {
            
            ZStack {
                
                Color.brown.ignoresSafeArea()
                
                VStack {
                    
                    ScrollView(.horizontal, showsIndicators: false) {

                            HStack {
                                Button(action: {}, label: {
                                    
                                    Text("Tous (16)")
                                    
                                }).buttonStyle(.borderedProminent)
                                
                                Button(action: {}, label: {
                                    
                                    Text("HPI (1)")
                                    
                                }).buttonStyle(.borderedProminent)
                                
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).buttonStyle(.borderedProminent)
                                
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).buttonStyle(.borderedProminent)
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).buttonStyle(.borderedProminent)
                                Button(action: {}, label: {
                                    
                                    Text("Besoin d'aide (16)")
                                    
                                }).buttonStyle(.borderedProminent)

                        }
                        .padding()
                    }
                    
                    ScrollView (.vertical, showsIndicators: false) {
                        
                        LazyVStack {
                            StudentCard()
                            StudentCard()
                            StudentCard()
                            StudentCard()
                            StudentCard()
                            StudentCard()
                            StudentCard()
                        }

                    }
                }
            }.navigationTitle("Mes Élèves")
        }
    }
}

#Preview {
    StudentList()
}
