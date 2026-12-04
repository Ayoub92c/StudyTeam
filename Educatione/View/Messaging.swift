import SwiftUI
import UIKit

struct Messaging: View {

    var statu: [StudentProfil] {
        students + teachers + assistants
    }

    @State private var search = ""
    @State private var showBusyAlert = false
    @State private var contactOccupe = ""

    // FILTRER LES UTILISATEURS
    var filteredUsers: [StudentProfil] {
        if search.isEmpty {
            return statu
        } else {
            return statu.filter {
                "\($0.firstName) \($0.lastName)"
                    .localizedCaseInsensitiveContains(search)
            }
        }
    }

    var body: some View {

        NavigationStack {
            ZStack {

                Color.background
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    
                    // Messagerie
                    Text("Messagerie")
                        .font(.largeTitle)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)

                    // BARRE DE RECHERCHE
                    HStack {

                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                        
                        TextField("Rechercher", text: $search)
                        
                        Image(systemName: "mic")
                            .foregroundStyle(.gray)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(Capsule())
                    .padding(.horizontal)

                    // Contact
                    ScrollView {
                        VStack(spacing: 15) {
                            ForEach(filteredUsers) { student in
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

                                    // nom + role
                                    VStack(alignment: .leading, spacing: 5) {

                                        Text("\(student.firstName) \(student.lastName)")
                                            .font(.headline)
                                            .bold()

                                        Text(student.role.name)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()

                                    // APPEL
                                    Button {

                                        contactOccupe = "\(student.firstName) \(student.lastName)"
                                        showBusyAlert = true

                                    } label: {
                                        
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

                                    // msg priver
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
                        .padding()
                    }
                }
                .padding(.top)
            }

            // simulation appel indispo
            .alert("Appel indisponible", isPresented: $showBusyAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("\(contactOccupe) est actuellement occupé(e). Veuillez réessayer plus tard.")
            }
            
        }
    }
}

#Preview {
    Messaging()
}
