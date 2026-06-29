//
//  ShortcutView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct ShortcutView: View {
    
    @State private var shortcutViewModel: ShortcutViewModel
    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()
        
    let selectedCategory: Category
    @State private var shortcutsInSelectedCategory: [Shortcut] = []
        
    init(selectedCategory: Category, viewModel: ShortcutViewModel? = nil) {
        self.selectedCategory = selectedCategory
        
        let initialViewModel = viewModel ?? AppContainer.shared.makeShortcutViewModel()
        _shortcutViewModel = State(initialValue: initialViewModel)
    }
    
    var body: some View {
        VStack {
            if searchViewModel.isSearching {
                SearchContentView(
                    searchViewModel: searchViewModel,
                    scope: .category(selectedCategory),
                    showsResultsHeader: false,
                    cell: categorySearchResultRow
                )
            } else {
                Table(shortcutsInSelectedCategory) {
                    TableColumn(
                        Text("Ação do atalho").fontWeight(.bold)
                    ) { shortcut in
                        Text(shortcut.name)
                    }
                    TableColumn(
                        Text("Teclas")
                            .fontWeight(.medium)
                            .foregroundStyle(.primary.opacity(0.5))
                    ) { shortcut in
                        Text(shortcut.keyCombination)
                    }
                    TableColumn(
                        Text("Favorito")
                            .fontWeight(.medium)
                            .foregroundStyle(.primary.opacity(0.5))
                    ) { shortcut in
                        FavoriteButtonView(viewModel: AppContainer.shared.makeFavoriteButtonViewModel(shortcutId: shortcut.id))
                    }
                }
            }
        }
        .navigationTitle(searchViewModel.isSearching ? "Buscando em \"\(selectedCategory.name)\"" : selectedCategory.name)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                SearchBarView(
                    viewModel: searchViewModel,
                    context: .app,
                    scope: .category(selectedCategory)
                )
                .frame(width: 260)
            }
        }
        .searchHistoryOverlay(
            viewModel: searchViewModel,
            context: .app,
            scope: .category(selectedCategory)
        )
        .onAppear {
            shortcutsInSelectedCategory = shortcutViewModel.fetchBy(category: selectedCategory)
        }
    }

    private func categorySearchResultRow(shortcut: Shortcut) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(shortcut.name)
                    .font(.body.weight(.medium))
                Text(shortcut.keyCombination)
                    .font(.caption)
                    .foregroundColor(.secondary)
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
}

#Preview {
    let category = PreviewMockContainer.generateMockData()
    let repository = ShortcutRepository(modelContext: PreviewMockContainer.context)
    let viewModel = ShortcutViewModel(repository: repository)
    ShortcutView(selectedCategory: category, viewModel: viewModel)
}
