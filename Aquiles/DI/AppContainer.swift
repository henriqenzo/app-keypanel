//
//  AppContainer.swift
//  Aquiles
//

import Foundation
import SwiftData

@MainActor
final class AppContainer {
    
    static let shared = AppContainer()
    
    // O Container inicializa o banco de dados uma única vez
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
    
    private lazy var appSettingsRepository: AppSettingsRepositoryProtocol = AppSettingsRepository(context: context)
    private lazy var categoryRepository: CategoryRepositoryProtocol = CategoryRepository(context: context)
    private lazy var favoriteRepository: FavoriteRepositoryProtocol = FavoriteRepository(context: context)
    private lazy var historyRepository: HistoryRepositoryProtocol = HistoryRepository(context: context)
    private lazy var shortcutRepository: ShortcutRepositoryProtocol = ShortcutRepository(context: context)
    private lazy var widgetTipRepository: WidgetTipRepositoryProtocol = WidgetTipRepository(context: context)
    
    // MARK: - ViewModels
    
    func makeSettingsViewModel() -> SettingsViewModel {
        return SettingsViewModel(repository: appSettingsRepository)
    }
    
    func makeFavoriteButtonViewModel(shortcutId: UUID) -> FavoriteButtonViewModel {
        return FavoriteButtonViewModel(repository: favoriteRepository, shortcutId: shortcutId)
    }
    
    // ViewModels que ainda não têm dependências
    func makeCategoriesViewModel() -> CategoriesViewModel {
        return CategoriesViewModel()
    }
    
    func makeFavoritesViewModel() -> FavoritesViewModel {
        return FavoritesViewModel()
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
