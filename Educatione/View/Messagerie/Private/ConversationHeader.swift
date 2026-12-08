
import SwiftUI

struct ConversationHeader: View {

    let student: Profil

    var body: some View {

        VStack(spacing: 15) {

            HStack(spacing: 12) {

                Image(student.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 65, height: 65)
                    .clipShape(Circle())

                Text("\(student.firstName) \(student.lastName)")
                    .font(.title2.bold())

                Spacer()

                Text(student.role.name)
                    .font(.title3)
            }
            .padding()
            .background(Color(.systemGray5))
            .clipShape(RoundedRectangle(cornerRadius: 35))

            Text("Aujourd'hui")
                .font(.system(size: 15))
                .padding(.horizontal, 25)
                .padding(.vertical, 8)
                .background(.white)
                .clipShape(Capsule())
        }
    }
}
