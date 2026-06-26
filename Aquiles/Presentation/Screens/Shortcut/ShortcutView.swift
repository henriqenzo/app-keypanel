//
//  ShortcutView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct ShortcutView: View {
    
    @State private var shortcutViewModel: ShortcutViewModel
        
    let selectedCategory: Category
    @State private var shortcutsInSelectedCategory: [Shortcut] = []
        
    init(selectedCategory: Category, viewModel: ShortcutViewModel? = nil) {
        self.selectedCategory = selectedCategory
        
        let initialViewModel = viewModel ?? AppContainer.shared.makeShortcutViewModel()
        _shortcutViewModel = State(initialValue: initialViewModel)
    }
    
    var body: some View {
        VStack {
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
        .navigationTitle(selectedCategory.name)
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
