//
//  AppContainer.swift
//  Aquiles
//

import Foundation
import SwiftData

@MainActor
final class AppContainer {
    
    static let shared = AppContainer()
    
    private lazy var modelContainer: ModelContainer = {
        let schema = Schema([
            AppSettingsEntity.self,
            CategoryEntity.self,
            HistoryEntity.self,
            ShortcutEntity.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Erro ao criar ModelContainer: \(error)")
        }
    }()
    
    private var context: ModelContext {
        modelContainer.mainContext
    }
    
    private init() {}
    
    // MARK: - Infra / Managers
    
    func makeMenuBarManager(panelManager: PanelManager) -> MenuBarManager {
        let appSettingsRepository: AppSettingsRepositoryProtocol = AppSettingsRepository(context: context)
        return MenuBarManager(panelManager: panelManager, settingsRepository: appSettingsRepository)
    }
    
    // MARK: - ViewModels
    
    func makeSettingsViewModel() -> SettingsViewModel {
        let appSettingsRepository: AppSettingsRepositoryProtocol = AppSettingsRepository(context: context)
        return SettingsViewModel(repository: appSettingsRepository)
    }
    
    func makeFavoriteButtonViewModel(shortcutId: UUID) -> FavoriteButtonViewModel {
        let favoriteRepository: FavoriteRepositoryProtocol = FavoriteRepository(modelContext: context)
        return FavoriteButtonViewModel(repository: favoriteRepository, shortcutId: shortcutId)
    }
    
    func makeCategoriesViewModel() -> CategoriesViewModel {
        let categoryRepository: CategoryRepositoryProtocol = CategoryRepository(modelContext: context)
        return CategoriesViewModel(repository: categoryRepository)
    }
    
    func makeFavoritesViewModel() -> FavoritesViewModel {
        let favoriteRepository: FavoriteRepositoryProtocol = FavoriteRepository(modelContext: context)
        return FavoritesViewModel(repository: favoriteRepository)
    }
    
    func makeOnboardViewModel() -> OnboardViewModel {
        return OnboardViewModel()
    }
    
    func makeRecommendedViewModel() -> RecommendedViewModel {
        return RecommendedViewModel()
    }
    
    func makeSearchViewModel() -> SearchViewModel {
        return SearchViewModel()
    }
    
    func makeShortcutViewModel() -> ShortcutViewModel {
        return ShortcutViewModel()
    }
}
