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
                    showsResultsHeader: false
                )
            } else {
                ShortcutTableView(shortcutsInSelectedCategory: shortcutsInSelectedCategory)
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


}

#Preview {
    let category = PreviewMockContainer.generateMockData()
    let repository = ShortcutRepository(modelContext: PreviewMockContainer.context)
    let viewModel = ShortcutViewModel(repository: repository)
    ShortcutView(selectedCategory: category, viewModel: viewModel)
}
