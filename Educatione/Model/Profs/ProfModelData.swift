//
//  ProfModelData.swift
//  Educatione
//
//  Created by Apprenant 20 on 07/12/2026.
//

import Foundation
import SwiftData

@available(iOS 26, *)
@Model
class TeacherAssistantProfil: Profil{
    @Relationship(deleteRule: .cascade, inverse: \Posts.user)
    var posts: [Posts] = []
    
    init(firstName: String, lastName: String, age: Int, role: Roles, image: String, posts: [Posts] = []) {
        self.posts = posts
        super.init(firstName: firstName, lastName: lastName, age: age, role: role, image: image, id: UUID())
    }
    
}



var teachers : [TeacherAssistantProfil] = [TeacherAssistantProfil(firstName: "Mathieu", lastName: "Didero", age: 17, role:  .teacher, image: "Mathieu", posts: [])]

var assistants : [TeacherAssistantProfil] = [TeacherAssistantProfil(firstName: "Enzo", lastName: "Lefebvre", age: 17, role: .assistant, image: "Enzo", posts: [])]

func userProfilDataInsert(context: ModelContext) {
    let descriptor = FetchDescriptor<TeacherAssistantProfil>()
    let existingCount = (try? context.fetchCount(descriptor)) ?? 0
        guard existingCount == 0 else { return }
    context.insert(teachers[0])
}
