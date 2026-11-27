//
//  ShortcutTableView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 29/06/26.
//

import SwiftUI

struct ShortcutTableView: View {
    
    var shortcuts: [Shortcut]
    
    var body: some View {
        Table(shortcuts) {
            TableColumn(
                Text("Ação do atalho")
                    .font(.system(size: 12))
                    .fontWeight(.bold)
                    .foregroundStyle(Color.DS.Content.primarySoft)
            ) { shortcut in
                VStack(alignment: .leading, spacing: 4) {
                    Text(shortcut.name)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Color.DS.Content.primary)
                    Text(shortcut.shortcutDescription ?? "")
                        .font(.system(size: 10))
                        .foregroundStyle(Color.DS.Content.secondary)
                }
            }
            .width(min: 200)
            TableColumn(
                Text("Teclas")
                    .font(.system(size: 12))
                    .fontWeight(.medium)
                    .foregroundStyle(Color.DS.Content.secondary)
            ) { shortcut in
                let keysArray = shortcut.keyCombination.parseKeyCombination()
                KeyCombinationView(keys: keysArray)
            }
            .width(150)
            TableColumn(
                Text("Favorito")
                    .font(.system(size: 12))
                    .fontWeight(.medium)
                    .foregroundStyle(Color.DS.Content.secondary)
            ) { shortcut in
                FavoriteButtonView(viewModel: AppContainer.shared.makeFavoriteButtonViewModel(shortcutId: shortcut.id))
            }
            .width(80)
        }
        .scrollIndicators(.hidden, axes: .horizontal)
        // Deixa o fundo da janela (Background/Window) aparecer atrás das linhas, como no Figma
        .scrollContentBackground(.hidden)
    }
}

#Preview {
    ShortcutTableView(shortcuts: [
        Shortcut(
            id: UUID(),
            category_id: UUID(),
            name: "Atalho de teste",
            keyCombination: "⌘ + V",
            shortcutDescription: "Descrição detalhada sobre o que o atalho faz",
            searchTerms: ["teste", "cmd", "command"],
            favorited: false
        ),
        Shortcut(
            id: UUID(),
            category_id: UUID(),
            name: "Atalho muito foda",
            keyCombination: "⌘ + C",
            shortcutDescription: "Descrição detalhada sobre o que o atalho faz",
            searchTerms: ["teste", "cmd", "command"],
            favorited: false
        )
    ])
}
