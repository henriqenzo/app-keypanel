//
//  ShortcutRepository.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import SwiftData

final class ShortcutRepository: ShortcutRepositoryProtocol {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchAll() -> [Shortcut] {
        let descriptor = FetchDescriptor<ShortcutEntity>(
            sortBy: [SortDescriptor(\.name)]
        )
        
        do {
            let entities = try modelContext.fetch(descriptor)
            return entities.map { $0.toDomain() }
        } catch {
            return []
        }
    }
    
    func fetchBy(category: Category) -> [Shortcut] {
        let categoryId = category.id
        
        let descriptor = FetchDescriptor<ShortcutEntity>(
            predicate: #Predicate<ShortcutEntity> { entity in
                entity.category.id == categoryId
            },
            sortBy: [SortDescriptor(\.name)]
        )
        
        do {
            let entities = try modelContext.fetch(descriptor)
            return entities.map { $0.toDomain() }
        } catch {
            print("Erro ao buscar atalhos por categoria: \(error)")
            return []
        }
    }
    
    func search(query: String) -> [Shortcut] {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return fetchAll()
        }
        
        let lowercasedQuery = query.lowercased()
        
        let descriptor = FetchDescriptor<ShortcutEntity>(
            predicate: #Predicate<ShortcutEntity> { entity in
                entity.name.localizedStandardContains(lowercasedQuery) ||
                entity.searchTerms.contains { $0.localizedStandardContains(lowercasedQuery) }
            },
            sortBy: [SortDescriptor(\.name)]
        )
        
        do {
            let entities = try modelContext.fetch(descriptor)
            return entities.map { $0.toDomain() }
        } catch {
            print("Erro ao realizar busca de atalhos: \(error)")
            return []
        }
    }
    
    func fetchSpecificShortcuts(names: [String]) throws -> [Shortcut] {
        let predicate = #Predicate<ShortcutEntity> { entity in
            names.contains(entity.name)
        }
        
        let descriptor = FetchDescriptor<ShortcutEntity>(predicate: predicate)
        
        // Busca as entidades do banco de dados
        let entities = try modelContext.fetch(descriptor)
        
        // Converte aqui dentro para objetos de domínio [Shortcut] antes de enviar para a ViewModel
        return entities.map { $0.toDomain() }
    }
}
