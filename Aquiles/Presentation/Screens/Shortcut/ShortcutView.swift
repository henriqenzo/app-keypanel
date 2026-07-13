//
//  ShortcutView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

/// Tela que exibe os atalhos de uma categoria específica que o usuário selecionou.
struct ShortcutView: View {
    
    @State private var shortcutViewModel: ShortcutViewModel
    
    // Estado de busca exclusivo desta categoria.
    // (Toda tela com Search Bar cria sua própria instância — mesmo padrão de PanelContentView e AppView.)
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
            // Se o usuário estiver ativamente buscando algo, esconde a tabela padrão da categoria
            // e renderiza a tela de resultados filtrados.
            if searchViewModel.isSearching {
                SearchContentView(
                    searchViewModel: searchViewModel,
                    scope: .category(selectedCategory),
                    showsResultsHeader: false
                )
            } else {
                // Caso contrário, mostra a tabela normal contendo todos os atalhos daquela categoria
                ShortcutTableView(shortcuts: shortcutsInSelectedCategory)
            }
        }
        // Muda o título da barra superior caso esteja rolando uma pesquisa
        .navigationTitle(currentNavigationTitle)
        
        // A categoria também usa toolbar manual:
        .toolbar {
            SearchScreenTitleToolbarItem(title: currentNavigationTitle)
            // Coloca a SearchBarView (context .app) no canto direito da toolbar desta categoria
            SearchBarToolbarItem(
                viewModel: searchViewModel,
                scope: .category(selectedCategory)
            )
        }
        // Ativa o histórico flutuante embaixo da barra de pesquisa dessa tela
        .searchHistoryOverlay(
            viewModel: searchViewModel,
            context: .app,
            scope: .category(selectedCategory)
        )
        .onAppear {
            shortcutsInSelectedCategory = shortcutViewModel.fetchBy(category: selectedCategory)
        }
    }

    // Título muda pra "Buscando em ..." enquanto isSearching for true, senão mostra o nome normal da categoria
    private var currentNavigationTitle: String {
        searchViewModel.isSearching ? "Buscando em \"\(selectedCategory.name)\"" : selectedCategory.name
    }
}

#Preview {
    let category = PreviewMockContainer.generateMockData()
    let repository = ShortcutRepository(modelContext: PreviewMockContainer.context)
    let viewModel = ShortcutViewModel(repository: repository)
    ShortcutView(selectedCategory: category, viewModel: viewModel)
}
