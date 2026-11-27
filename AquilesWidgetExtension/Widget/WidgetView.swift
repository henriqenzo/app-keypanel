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
    
    @Environment(\.widgetFamily) private var family

    var body: some View {
        if family == .systemSmall {
            VStack(alignment: .leading, spacing: 16) {
                if let shortcut = entry.shortcut {
                    HStack {
                        Text(shortcut.name)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.primary)
                            .widgetAccentable()
                            .minimumScaleFactor(0.6)
                        
                        Spacer()
                        
                        Button(intent: ToggleFavoriteIntent(shortcutId: shortcut.id)) {
                            Image(systemName: shortcut.favorited ? "star.fill" : "star")
                                .font(.system(size: 14, weight: .medium))
                        }
                        .buttonStyle(.plain)
                    }
                    
                    Text(shortcut.shortcutDescription ?? "")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                        .lineLimit(nil)
                        .multilineTextAlignment(.leading)
                        .minimumScaleFactor(0.5)
                    
                    KeyCombinationView(keys: shortcut.keyCombination.parseKeyCombination())
                } else {
                    Text("Nenhum atalho encontrado. Abra o app principal.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .containerBackground(.background, for: .widget)
            .widgetURL(URL(string: "aquiles://library"))
        } else if family == .systemMedium {
            VStack(alignment: .leading, spacing: 16) {
                if let shortcut = entry.shortcut {
                    HStack {
                        Text(shortcut.name)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.primary)
                            .widgetAccentable()
                        
                        Spacer()
                        
                        Button(intent: ToggleFavoriteIntent(shortcutId: shortcut.id)) {
                            Image(systemName: shortcut.favorited ? "star.fill" : "star")
                                .font(.system(size: 16, weight: .medium))
                        }
                        .buttonStyle(.plain)
                    }
                    
                    Text(shortcut.shortcutDescription ?? "")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                        .lineLimit(nil)
                        .multilineTextAlignment(.leading)
                    
                    KeyCombinationView(keys: shortcut.keyCombination.parseKeyCombination())
                        .padding(.top, 4)
                } else {
                    Text("Nenhum atalho encontrado. Abra o app principal.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding(6)
            .containerBackground(.background, for: .widget)
            .widgetURL(URL(string: "aquiles://library"))
        }
    }
}
