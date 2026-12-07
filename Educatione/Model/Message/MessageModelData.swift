//
//  MessageModelData.swift
//  Educatione
//
//  Created by Apprenant 20 on 07/12/2026.
//

import Foundation

struct Message: Identifiable {
    var id = UUID()
    var text: String
    var date: Date
    var isSentByMe: Bool
}
