
import SwiftUI
import Combine

final class MessageFileManager: ObservableObject {

    @Published var showFileImporter = false

    func message(from result: Result<[URL], Error>) -> Message? {

        switch result {

        case .success(let urls):

            guard let fichier = urls.first else {
                return nil
            }

            return Message(
                text: "📎 \(fichier.lastPathComponent)",
                date: .now,
                isSentByMe: true
            )

        case .failure(let error):

            print("Erreur fichier : \(error.localizedDescription)")
            return nil
        }
    }
}
