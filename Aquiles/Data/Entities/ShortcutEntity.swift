//
//  ShortcutEntity.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import SwiftData

@Model
final class ShortcutEntity {
    @Attribute(.unique) var id: UUID
    var category: CategoryEntity
    var name: String
    var keyCombination: String
    var shortcutDescription: String?
    var searchTerms: [String]
    var favorited: Bool
    var favorited_at: Date?
    
    init(
        id: UUID = UUID(),
        category: CategoryEntity,
        name: String,
        keyCombination: String,
        shortcutDescription: String? = nil,
        searchTerms: [String],
        favorited: Bool = false,
        favorited_at: Date? = nil
    ) {
        self.id = id
        self.category = category
        self.name = name
        self.keyCombination = keyCombination
        self.shortcutDescription = shortcutDescription
        self.searchTerms = searchTerms
        self.favorited = favorited
        self.favorited_at = favorited_at
    }
}
