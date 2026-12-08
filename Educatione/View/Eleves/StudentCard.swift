import SwiftUI

struct StudentCard: View {
    
    var studentCard : StudentProfil
    
    var body: some View {
        
        ZStack {
            
//            Color.brown.ignoresSafeArea()
            
            HStack {
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    HStack(alignment: .top) {
                        HStack {
                            
                            Image(studentCard.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width : 70)
                            
                            VStack(alignment: .leading) {
                                
                                Text("\(studentCard.firstName) \(studentCard.lastName)")
                                        .bold()
                                        .font(.title3)
                               
                                HStack(spacing: 20) {
                                    Text(studentCard.grade.name)
                                    Text(studentCard.subject.name)
                                }
                                .padding(.bottom, 4)
                                Text(studentCard.note)
                                    .font(.system(size : 10))
                                    .foregroundStyle(.gray)
                            }
                        }
                        Spacer()
                        
                        
                        Text(studentCard.problems?.name ?? "" )
                            .padding(8)
                            .background(studentCard.problems?.color)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .font(.system(size: 12))
                            .bold()
                            .foregroundStyle(.white)
                        
                    }
                    
                    HStack /*4*/ {
                        
                        ForEach(studentCard.indicators ?? [], id: \.self) { students in
                               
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
                        } //Fin de la boucle
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                    }// FIn de la HStack 4
                }
               
                Spacer()
                
            }
            .padding()
//                .background()
//                .clipShape(RoundedRectangle(cornerRadius: 20))
//                .padding(12)
        }
    }
}

#Preview {
    StudentCard(studentCard: students[0])
}
