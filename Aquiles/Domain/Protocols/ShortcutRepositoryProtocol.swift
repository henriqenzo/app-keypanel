//
//  ShortcutRepositoryProtocol.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

protocol ShortcutRepositoryProtocol {
    func fetchAll() throws -> [Shortcut]
    func fetchBy(category: Category) -> [Shortcut]
    func search(query: String) -> [Shortcut]
    func fetchSpecificShortcuts(names: [String]) throws -> [Shortcut]
}
