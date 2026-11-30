//
//  EducationeApp.swift
//  Educatione
//
//  Created by apprenant38 on 27/11/2026.
//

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
