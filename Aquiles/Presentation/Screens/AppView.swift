//
//  AppView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import SwiftUI
import SwiftData

enum MenuItem: String, CaseIterable, Identifiable {
    case library = "Biblioteca"
    case favorites = "Favoritos"
    case settings = "Configurações"
    
    var id: MenuItem { self }
}

struct AppView: View {
    
    @EnvironmentObject private var panelManager: PanelManager
    
    @State private var selectedItem: MenuItem = .library
    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()
    
    /// Scope de busca varia de acordo com a aba selecionada:
    /// na Biblioteca busca em todos os atalhos, em Favoritos busca apenas
    /// entre os atalhos favoritados.
    private var currentScope: SearchScope {
        switch selectedItem {
        case .library:
            return .library
        case .favorites:
            return .favorites
        case .settings:
            return .library
        }
    }
    
    var body: some View {
        NavigationSplitView {
            List(MenuItem.allCases, selection: $selectedItem) { item in
                Label(item.rawValue, systemImage: icon(for: item))
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 400)
        } detail: {
            NavigationStack {
                Group {
                    if searchViewModel.isSearching {
                        SearchContentView(
                            searchViewModel: searchViewModel,
                            scope: currentScope,
                            showsResultsHeader: false,
                            cell: appSearchResultRow
                        )
                        .navigationTitle("Buscando em \"\(currentScope.title)\"")
                        .toolbar { searchToolbarItem }
                    } else {
                        switch selectedItem {
                        case .library:
                            CategoriesView()
                                .navigationTitle(selectedItem.rawValue)
                                .toolbar { searchToolbarItem }
                            
                        case .favorites:
                            FavoritesView(
                                viewModel: AppContainer.shared.makeFavoritesViewModel(), windowOrigin: .app
                            )
                            .navigationTitle(selectedItem.rawValue)
                            .toolbar { searchToolbarItem }
                            
                        case .settings:
                            SettingsView()
                                .navigationTitle(selectedItem.rawValue)
                        }
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 450, ideal: 600)
        }
        .searchHistoryOverlay(viewModel: searchViewModel, context: .app, scope: currentScope)
        .frame(minWidth: 650, minHeight: 400)
        .background(
            WindowAccessor { window in
                panelManager.appWindow = window
            }
        )
    }

    @ToolbarContentBuilder
    private var searchToolbarItem: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            SearchBarView(viewModel: searchViewModel, context: .app, scope: currentScope)
                .frame(width: 260, height: 28) //  Define uma altura explícita padrão para barras do macOS
                            .clipped()
        }
    }
    
    private func appSearchResultRow(shortcut: Shortcut) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(shortcut.name)
                    .font(.body.weight(.medium))
                Text(shortcut.keyCombination)
                    .font(.caption)
                    .foregroundColor(.secondary)
                if let description = shortcut.shortcutDescription, !description.isEmpty {
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            FavoriteButtonView(
                viewModel: AppContainer.shared.makeFavoriteButtonViewModel(shortcutId: shortcut.id)
            )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private func icon(for item: MenuItem) -> String {
        switch item {
        case .library:   return "keyboard"
        case .favorites: return "star"
        case .settings:  return "gear"
        }
    }
}

#Preview {
    AppView()
}
