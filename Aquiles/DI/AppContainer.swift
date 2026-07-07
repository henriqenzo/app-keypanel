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
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false,
            groupContainer: .identifier("group.challenge15.aquiles")
        )
        
        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            let seeder = DataSeeder(modelContext: container.mainContext)
            seeder.seedIfNeeded()
                        
            return container
        } catch {
            fatalError("Erro ao criar ModelContainer: \(error)")
        }
    }()
    
    private var context: ModelContext {
        modelContainer.mainContext
    }
    
    private init() {
        _ = modelContainer
    }
    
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

        // Atualize o seu método para aceitar a settingsViewModel necessária
        func makeOnboardViewModel(settingsViewModel: SettingsViewModel) -> OnboardViewModel {
            return OnboardViewModel(settingsViewModel: settingsViewModel)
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
    
//    func makeOnboardViewModel() -> OnboardViewModel {
//        return OnboardViewModel()
//    }
//
    func makeRecommendedViewModel() -> RecommendedViewModel {
        let shortcutRepository: ShortcutRepositoryProtocol = ShortcutRepository(modelContext: context)
        return RecommendedViewModel(repository: shortcutRepository)
    }

    // MARK: - Search
    /// SearchViewModel com histórico persistido + busca nos atalhos
    func makeSearchViewModel() -> SearchViewModel {
        let historyRepository: HistoryRepositoryProtocol = HistoryRepository(modelContext: context)
        let shortcutRepository: ShortcutRepositoryProtocol = ShortcutRepository(modelContext: context)
        return SearchViewModel(
            historyRepository: historyRepository,
            shortcutRepository: shortcutRepository
        )
    }
    
    func makeShortcutViewModel() -> ShortcutViewModel {
        let shortcutRepository: ShortcutRepositoryProtocol = ShortcutRepository(modelContext: context)
        return ShortcutViewModel(repository: shortcutRepository)
    }
}
