import SwiftUI
import SwiftData

@main
struct EducationeApp: App {
    var body: some Scene {
        WindowGroup {
            ViewTab()
        }.modelContainer(for: StudentProfil.self )
    }
}
