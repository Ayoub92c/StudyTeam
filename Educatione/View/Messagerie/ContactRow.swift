import SwiftUI

struct ContactRow: View {

    var student: Profil
    var onCall: () -> Void

    var body: some View {

        HStack(spacing: 12) {

            // PHOTO

            Image(student.image)
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(Circle())
                .overlay(alignment: .bottomTrailing) {

                    Circle()
                        .fill(.green)
                        .frame(width: 13, height: 13)
                        .overlay {

                            Circle()
                                .stroke(.white, lineWidth: 2)
                        }
                }

            // NOM ET RÔLE

            VStack(alignment: .leading, spacing: 5) {

                Text("\(student.firstName) \(student.lastName)")
                    .font(.headline)
                    .bold()

                Text(student.role.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // BOUTON APPEL

            Button(action: onCall) {

                Image(systemName: "phone")
                    .font(.title2)
                    .foregroundStyle(.blue)
                    .frame(width: 42, height: 42)
                    .background(.ultraThinMaterial)
                    .clipShape(Circle())
                    .overlay {

                        Circle()
                            .stroke(Color.white.opacity(0.9))
                    }
            }

            // MESSAGE PRIVÉ

            NavigationLink {

                msgPrivate(student: student)

            } label: {

                Image(systemName: "message")
                    .font(.title2)
                    .foregroundStyle(.blue)
                    .frame(width: 42, height: 42)
                    .background(.ultraThinMaterial)
                    .clipShape(Circle())
                    .overlay {

                        Circle()
                            .stroke(Color.white.opacity(0.9))
                    }
            }
        }
        .padding()
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
