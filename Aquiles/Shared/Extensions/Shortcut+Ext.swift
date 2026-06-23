//
//  ShortcutEntity+Ext.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

extension ShortcutEntity {
    func toDomain() -> Shortcut {
        return Shortcut(
            id: self.id,
            category_id: self.category.id,
            name: self.name,
            keyCombination: self.keyCombination,
            shortcutDescription: self.shortcutDescription,
            searchTerms: self.searchTerms,
            favorited: self.favorited,
            favorited_at: self.favorited_at
        )
    }
}

extension Shortcut {
    func toEntity(categoryEntity: CategoryEntity) -> ShortcutEntity {
        return ShortcutEntity(
            id: self.id,
            category: categoryEntity,
            name: self.name,
            keyCombination: self.keyCombination,
            shortcutDescription: self.shortcutDescription,
            searchTerms: self.searchTerms,
            favorited: self.favorited,
            favorited_at: self.favorited_at
        )
    }
}


