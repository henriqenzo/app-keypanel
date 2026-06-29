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
        fetchAll().filter { shortcut in
            shortcut.category_id == category.id
        }
    }
    
    func search(query: String) -> [Shortcut] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return fetchAll() }
        
        //  SwiftData NÃO suporta #Predicate com .contains em arrays de String
        // Solução: busca todos e filtra em memória
        let lowercased = trimmed.lowercased()
        return fetchAll().filter { shortcut in
            shortcut.name.lowercased().contains(lowercased) ||
            shortcut.searchTerms.contains { $0.lowercased().contains(lowercased) }
        }
    }
}
