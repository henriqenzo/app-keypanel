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
            ShortcutTableView(shortcutsInSelectedCategory: shortcutsInSelectedCategory)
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
