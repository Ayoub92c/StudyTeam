import SwiftUI

struct msgPrivate: View {

    var student: StudentProfil

    @State private var message = ""

    var body: some View {

        ZStack {
            Color.background
                .ignoresSafeArea()

            VStack(spacing: 15) {

                // PROFIL
                HStack(spacing: 12) {

                    Image(student.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 65, height: 65)
                        .clipShape(Circle())
                        .overlay(alignment: .bottomTrailing) {
                            Circle()
                                .fill(.green)
                                .frame(width: 13, height: 13)
                        }

                    // NOM ET PRÉNOM
                    VStack(alignment: .leading) {
                        Text("\(student.firstName) \(student.lastName)")
                            .font(.title2)
                            .bold()

                        Text(student.role.name)
                            .font(.subheadline)
                    }

                    Spacer()

                    // GRADE
                    Text(student.grade.name)
                        .font(.title3)
                }
                .padding()
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 35))

                // DATE
                Text("Aujourd'hui 10H30")
                    .font(.system(size: 17))
                    .padding(.horizontal, 35)
                    .padding(.vertical, 9)
                    .background(.white)
                    .clipShape(Capsule())

                Spacer()

                // BARRE DE MESSAGE
                HStack(spacing: 12) {

                    Image(systemName: "plus")
                        .font(.title2)

                    TextField("Message", text: $message)

                    Image(systemName: "mic")
                        .font(.title2)
                }
                .padding()
                .background(.white)
                .clipShape(Capsule())
            }
            .padding()
        }
    }
}


#Preview {
    msgPrivate(student: students[0])
}
