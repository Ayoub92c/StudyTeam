
import SwiftUI
import Combine

final class MessageFileManager: ObservableObject {

    @Published var showFileImporter = false

    func readFile(
        from result: Result<[URL], Error>
    ) -> (data: Data, name: String)? {

        switch result {

        case .success(let urls):

            guard let url = urls.first else {
                return nil
            }

            let access = url.startAccessingSecurityScopedResource()

            defer {
                if access {
                    url.stopAccessingSecurityScopedResource()
                }
            }

            do {
                let data = try Data(contentsOf: url)

                return (
                    data: data,
                    name: url.lastPathComponent
                )

            } catch {
                print("Erreur de lecture du fichier : \(error.localizedDescription)")
                return nil
            }

        case .failure(let error):

            print("Erreur d'importation : \(error.localizedDescription)")
            return nil
        }
    }
}
