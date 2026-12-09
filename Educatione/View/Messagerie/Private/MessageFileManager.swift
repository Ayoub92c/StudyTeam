
import SwiftUI
import Combine

private enum MessageFileError: LocalizedError, Sendable {

    case noFile
    case readFailed

    var errorDescription: String? {
        switch self {
        case .noFile:
            return "Aucun fichier sélectionné."
        case .readFailed:
            return "Impossible de lire le fichier."
        }
    }
}

@MainActor
final class MessageFileManager: ObservableObject {

    @Published var showFileImporter = false

    func readFile(
        from result: Result<[URL], Error>
    ) async throws -> (data: Data, name: String) {

        let urls: [URL]

        switch result {
        case .success(let selectedURLs):
            urls = selectedURLs

        case .failure(let error):
            throw error
        }

        guard let url = urls.first else {
            throw MessageFileError.noFile
        }

        return try await Task.detached(
            priority: .userInitiated
        ) {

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
                throw MessageFileError.readFailed
            }

        }.value
    }
}
