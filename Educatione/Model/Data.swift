//
//  Data.swift
//  Educatione
//
//  Created by apprenant40 on 30/11/2026.
//

import Foundation
import SwiftData

@Model final class StudentProfil {
    var firstName : String
    var lastName : String
    var age : Int
    var grade : String //Grades
    var role : String //Roles
    var subject : String
    var note : String
    
    init(firstName: String, lastName: String, age: Int, grade: String /*Grades*/, role : String /*Roles*/, subject : String, note : String) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.grade = grade
        self.role = role
        self.subject = subject
        self.note = note
    }
}

var students : [StudentProfil] = [StudentProfil(firstName: "Stéphanie", lastName: "Hulo", age: 17, grade: "" /*.premiere*/ , role: "" /*.student*/ , subject: "Anglais", note: "Élèves sérieuse et demandeur de travail")]

var teachers : [StudentProfil] = [StudentProfil(firstName: "Stéphanie", lastName: "Hulo", age: 17, grade: "" /*.premiere*/ , role: "" /*.student*/ , subject: "Anglais", note: "Élèves sérieuse et demandeur de travail")]

var assistants : [StudentProfil] = [StudentProfil(firstName: "Stéphanie", lastName: "Hulo", age: 17, grade: "" /*.premiere*/ , role: "" /*.student*/ , subject: "Anglais", note: "Élèves sérieuse et demandeur de travail")]




enum Grades : Codable {
    
    case second, premiere , terminale
    
    var name : String {
        switch self {
        case .second :
            return "2nd"
        case .premiere :
            return "1ère"
        case .terminale :
            return "Terminale"
            
        }
    }
}

enum Roles : Codable {
    case teacher, student , assistant
    
    var name : String {
        switch self {
        case .teacher :
            return "Professeur"
        case .student :
            return "Élève"
        case .assistant :
            return "Accompagnant"
            
        }
    }
}
