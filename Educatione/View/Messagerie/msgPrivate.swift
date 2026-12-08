
import SwiftUI

struct msgPrivate: View {

    var student: Profil

    var body: some View {
        MessageConversationView(student: student)
    }
}

#Preview {
    msgPrivate(student: students[0])
}
 
