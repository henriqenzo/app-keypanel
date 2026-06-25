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
    
    // MARK: - Repositories
    
//    private lazy var appSettingsRepository: AppSettingsRepositoryProtocol = AppSettingsRepository(context: context)
//    
//    private lazy var categoryRepository: CategoryRepositoryProtocol = CategoryRepository(modelContext: context)
//    
//    private lazy var favoriteRepository: FavoriteRepositoryProtocol = FavoriteRepository(modelContext: context)
//    
//    private lazy var historyRepository: HistoryRepositoryProtocol = HistoryRepository(modelContext: context)
//    
//    private lazy var shortcutRepository: ShortcutRepositoryProtocol = ShortcutRepository(modelContext: context)
//    
//    private lazy var widgetTipRepository: WidgetTipRepositoryProtocol = WidgetTipRepository()
    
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
        return CategoriesViewModel()
    }
    
    func makeFavoritesViewModel() -> FavoritesViewModel {
        let favoriteRepository: FavoriteRepositoryProtocol = FavoriteRepository(modelContext: context)
        return FavoritesViewModel()
    }
    
    func makeOnboardViewModel() -> OnboardViewModel {
        // Não existe ainda
        return OnboardViewModel()
    }
    
    func makeRecommendedViewModel() -> RecommendedViewModel {
        // Não existe ainda
        return RecommendedViewModel()
    }
    
    func makeSearchViewModel() -> SearchViewModel {
        // Não existe ainda
        return SearchViewModel()
    }
    
    func makeShortcutViewModel() -> ShortcutViewModel {
        // Não existe ainda
        return ShortcutViewModel()
    }
}
