import SwiftUI

struct MessageSearchBar: View {

    @Binding var search: String

    var body: some View {

        HStack {

            // LOUPE

            Image(systemName: "magnifyingglass")
                .foregroundStyle(.gray)

            // RECHERCHE

            TextField("Rechercher", text: $search)

            // MICROPHONE

            Image(systemName: "mic")
                .foregroundStyle(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(Capsule())
        .padding(.horizontal)
    }
}
