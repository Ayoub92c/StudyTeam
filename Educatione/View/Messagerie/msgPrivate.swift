
import SwiftUI
import SwiftData

struct msgPrivate: View {

    var student: Profil

    var body: some View {
        MessageConversationView(student: student)
    }
}

#Preview {
    msgPrivate(student: students[0])
        .modelContainer(
            for: [
                Profil.self,
                StudentProfil.self,
                TeacherAssistantProfil.self,
                Message.self
            ],
            inMemory: true
        )
}
