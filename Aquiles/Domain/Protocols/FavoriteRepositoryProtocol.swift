//
//  FavoriteRepositoryProtocol.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

protocol FavoriteRepositoryProtocol {
    // Retorna todos os atalhos que têm favorited == true
    func fetchFavorites() throws -> [Shortcut]
    
    // Inverte o favorito de um atalho: se era true vira false, e vice-versa
    func toggleFavorite(shortcutId: UUID) throws -> Void
    
    // Retorna true se o atalho for favorito, false se não for
    func isFavorited(shortcutId: UUID) throws -> Bool
}




