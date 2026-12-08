import SwiftUI

struct Messaging: View {

    private var statu: [Profil] {
        students + teachers + assistants
    }

    @State private var search = ""
    @State private var showBusyAlert = false
    @State private var contactOccupe = ""

    // Filtre

    private var filteredUsers: [Profil] {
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

                    // TITRE

                    Text("Messagerie")
                        .font(.largeTitle)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)

                    // RECHERCHE

                    MessageSearchBar(search: $search)
                    
                    // liste de contact

                    ScrollView {

                        LazyVStack(spacing: 15) {

                            ForEach(filteredUsers) { student in

                                ContactRow(
                                    student: student,
                                    onCall: {
                                        contactOccupe =
                                        "\(student.firstName) \(student.lastName)"

                                        showBusyAlert = true
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
                .padding(.top)
            }

            // ALERTE APPEL

            .alert(
                "Appel indisponible",
                isPresented: $showBusyAlert
            ) {

                Button("OK", role: .cancel) { }

            } message: {

                Text(
                    "Vous ne pouvez pas contactez \(contactOccupe). Vous devez prendre RDV"
                )
            }
        }
    }
}

#Preview {
    Messaging()
}
