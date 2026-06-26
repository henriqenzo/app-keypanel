//
//  ShortcutViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

@Observable
class ShortcutViewModel {
    
    var allShortcuts: [Shortcut]?
    
    private let repository: ShortcutRepositoryProtocol
    
    init(repository: ShortcutRepositoryProtocol) {
        self.repository = repository
        fetchAll()
    }
    
    func fetchAll() {
        do {
            self.allShortcuts = try repository.fetchAll()
        } catch {
            print("Erro ao buscar todos os atalhos: \(error)")
        }
    }
    
    func fetchBy(category: Category) -> [Shortcut] {
        return repository.fetchBy(category: category)
    }
    
    func searchBy(query: String) -> [Shortcut] {
        return repository.search(query: query)
    }
}
