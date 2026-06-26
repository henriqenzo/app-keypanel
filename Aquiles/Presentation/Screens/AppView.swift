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

    var body: some View {
        NavigationSplitView {
            List(MenuItem.allCases, selection: $selectedItem) { item in
                Label(item.rawValue, systemImage: icon(for: item))
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 400)
        } detail: {
            NavigationStack() {
                Group {
                    switch selectedItem {
                    case .library:
                        CategoriesView()
                            .navigationTitle(selectedItem.rawValue)

                    case .favorites:
                        FavoritesView(
                            viewModel: AppContainer.shared.makeFavoritesViewModel()
                        )
                        .navigationTitle(selectedItem.rawValue)

                    case .settings:
                        SettingsView()
                            .navigationTitle(selectedItem.rawValue)
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 450, ideal: 600)
        }
        .frame(minWidth: 600, minHeight: 400)
        .background(
            WindowAccessor { window in
                panelManager.appWindow = window
            }
        )
    }

    private func icon(for item: MenuItem) -> String {
        switch item {
        case .library:
            return "keyboard"

        case .favorites:
            return "star"

        case .settings:
            return "gear"
        }
    }
}

#Preview {
    AppView()
}
