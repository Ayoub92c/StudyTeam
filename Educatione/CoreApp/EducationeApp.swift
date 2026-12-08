import SwiftUI
import SwiftData

@main
struct EducationeApp: App {
    var body: some Scene {
        WindowGroup {
            ViewTab()
        }.modelContainer(for: [Profil.self, StudentProfil.self, TeacherAssistantProfil.self, Message.self] ){ result in
            switch result {
            case .success(let container):
                postDataInsert(context: container.mainContext)
                studentDataInsert(context: container.mainContext)
                userProfilDataInsert(context: container.mainContext)
            case .failure(let error):
                print("Erreur SwiftData : \(error)")
            }
        }
    }
}
