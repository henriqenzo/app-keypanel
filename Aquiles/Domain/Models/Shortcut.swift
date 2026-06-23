//
//  Shortcut.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

struct Shortcut: Identifiable {
    let id: UUID
    let category_id: UUID
    let name: String
    let keyCombination: String
    let shortcutDescription: String?
    let searchTerms: [String]
    var favorited: Bool
    var favorited_at: Date?
}
