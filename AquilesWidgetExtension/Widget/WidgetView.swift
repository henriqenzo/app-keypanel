//
//  WidgetView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 03/07/26.
//

import SwiftUI
import AppIntents
import WidgetKit

struct DailyShortcutWidgetView: View {
    var entry: DailyShortcutProvider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Atalho do Dia")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            if let shortcut = entry.shortcut {
                Text(shortcut.name)
                    .font(.headline)
                    .lineLimit(2)
                
                Spacer()
                
                HStack {
                    // Botão interativo usando o AppIntent que criamos
                    Button(intent: ToggleFavoriteIntent(shortcutId: shortcut.id)) {
                        Label(
                            shortcut.favorited ? "Favoritado" : "Favoritar",
                            systemImage: shortcut.favorited ? "star.fill" : "star"
                        )
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(shortcut.favorited ? .yellow : .blue)
                    
                    Spacer()
                }
            } else {
                Text("Nenhum atalho encontrado. Abra o app principal.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .containerBackground(.background, for: .widget)
    }
}
