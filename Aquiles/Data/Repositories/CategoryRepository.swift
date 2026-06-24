//
//  CategoryRepository.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import SwiftData

final class CategoryRepository: CategoryRepositoryProtocol {
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    // Retorna todas as categorias ordenadas alfabeticamente pelo nome
    func fetchAll() -> [Category] {
        let descriptor = FetchDescriptor<CategoryEntity>(
            sortBy: [SortDescriptor(\.name, order: .forward)]
        )
        
        let entities = (try? modelContext.fetch(descriptor)) ?? []
        return entities.map { $0.toDomain() }
    }
}


