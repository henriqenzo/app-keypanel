//
//  WidgetContainer.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 03/07/26.
//

import Foundation
import SwiftData

@MainActor
final class WidgetContainer {
    static let shared = WidgetContainer()
    
    let modelContainer: ModelContainer
    
    private init() {
        let schema = Schema([
            ShortcutEntity.self,
        ])
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false,
            groupContainer: .identifier("group.challenge15.aquiles")
        )
        
        do {
            self.modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Erro ao inicializar o ModelContainer do Widget: \(error)")
        }
    }
    
    var context: ModelContext {
        modelContainer.mainContext
    }
    
    func makeFavoriteRepository() -> FavoriteRepositoryProtocol {
        return FavoriteRepository(modelContext: context)
    }
    
    func makeShortcutRepository() -> ShortcutRepositoryProtocol {
        return ShortcutRepository(modelContext: context)
    }
}
