//
//  PreviwMockContainer.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 24/06/26.
//

import Foundation
import SwiftData

struct PreviewMockContainer {
    // 1. Um container estático que serve para o app inteiro nos Previews
    static let shared: ModelContainer = {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        do {
            // Inicializa todas as entidades do seu banco aqui
            return try ModelContainer(for: ShortcutEntity.self, CategoryEntity.self, configurations: config)
        } catch {
            fatalError("Falha ao inicializar o banco de dados de Preview: \(error)")
        }
    }()
    
    // 2. Um atalho estático para pegar o contexto de forma limpa
    static var context: ModelContext {
        shared.mainContext
    }
    
    // 3. Método gerador para criar dados fakes iniciais sempre que o Preview abrir
    static func generateMockData() -> Category {
        // Limpa o banco em memória para não duplicar dados entre re-renderizações do Preview
        try? context.delete(model: ShortcutEntity.self)
        try? context.delete(model: CategoryEntity.self)
        
        let mockCategory = CategoryEntity(name: "Geral")
        context.insert(mockCategory)
        
        // Vamos criar alguns atalhos fakes para testar diferentes cenários
        let copyShortcut = ShortcutEntity(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111111")!, // ID fixo para testes se precisar
            category: mockCategory,
            name: "Copiar",
            keyCombination: "⌘ + C",
            searchTerms: ["copy", "copiar"],
            favorited: false
        )
        
        let pasteShortcut = ShortcutEntity(
            id: UUID(),
            category: mockCategory,
            name: "Colar",
            keyCombination: "⌘ + V",
            searchTerms: ["paste", "colar"],
            favorited: true // Um já favoritado para testar a estrela amarela!
        )
        
        context.insert(copyShortcut)
        context.insert(pasteShortcut)
        
        try? context.save()
        
        return mockCategory.toDomain()
    }
}
