import SwiftUI

struct StudentCard: View {
    
    var studentCard : StudentProfil
    
    var body: some View {
        
        VStack (alignment: .leading, spacing: 20) {
            
            HStack {
                
                Image("eleve")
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
    StudentCard(studentCard: students[0])
}
