//
//  DataSeeder.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 25/06/26.
//

import Foundation
import SwiftData

final class DataSeeder {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func seedIfNeeded() {
        let descriptor = FetchDescriptor<CategoryEntity>()
        guard let count = try? modelContext.fetchCount(descriptor), count == 0 else {
            return
        }
        
        guard let categoriesURL = Bundle.main.url(forResource: "seed-categories", withExtension: "json"),
              let shortcutsURL = Bundle.main.url(forResource: "seed-shortcuts", withExtension: "json") else {
            print("Arquivos de seed não encontrados.")
            return
        }
        
        do {
            let categoriesData = try Data(contentsOf: categoriesURL)
            let shortcutsData = try Data(contentsOf: shortcutsURL)
            
            let decoder = JSONDecoder()
            
            let domainCategories = try decoder.decode([Category].self, from: categoriesData)
            let domainShortcuts = try decoder.decode([Shortcut].self, from: shortcutsData)
            
            var categoryEntities: [UUID: CategoryEntity] = [:]
            
            for cat in domainCategories {
                let entity = CategoryEntity(id: cat.id, name: cat.name)
                modelContext.insert(entity)
                categoryEntities[cat.id] = entity
            }
            
            for sh in domainShortcuts {
                guard let categoryEntity = categoryEntities[sh.category_id] else { continue }
                
                let entity = ShortcutEntity(
                    id: sh.id,
                    category: categoryEntity, 
                    name: sh.name,
                    keyCombination: sh.keyCombination,
                    shortcutDescription: sh.shortcutDescription,
                    searchTerms: sh.searchTerms,
                    favorited: sh.favorited,
                    favoritedAt: sh.favoritedAt
                )
                modelContext.insert(entity)
            }
            
            try modelContext.save()
            print("Banco de dados populado com sucesso!")
            
        } catch {
            print("Erro ao popular o banco de dados: \(error)")
        }
    }
}
