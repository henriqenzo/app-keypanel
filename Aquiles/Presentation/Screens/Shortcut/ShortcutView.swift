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
    // Ele não reutiliza o ViewModel da Biblioteca para que o texto e os resultados da tela anterior não vazem.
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
        // - título à esquerda, para manter o mesmo visual da Biblioteca/Favoritos;
        // - Search Bar à direita, separada do botão voltar nativo do NavigationStack.
        .toolbar {
            SearchScreenTitleToolbarItem(title: currentNavigationTitle)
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
