import SwiftUI
import SwiftData

@main
struct EducationeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: StudentProfil.self )
    }
}
