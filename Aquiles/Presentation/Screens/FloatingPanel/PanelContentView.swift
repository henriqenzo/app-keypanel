//
//  PanelContentView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct PanelContentView: View {
    @EnvironmentObject var panelManager: PanelManager
    @State var selectedMenu: Int = 0

    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()

    var body: some View {
        VStack(spacing: 0) {

            HStack(spacing: 8) {
                SearchBarView(viewModel: searchViewModel, context: .floatingPanel, scope: .library)
                    .frame(maxWidth: .infinity)

                Button {
                    panelManager.showApp()
                } label: {
                    Image(systemName: "house")
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 12)
            .padding(.top, 10)
            .padding(.bottom, 8)

            Divider()

            if searchViewModel.isSearching {
                SearchContentView(
                    searchViewModel: searchViewModel,
                    context: .floatingPanel,
                    scope: .library,
                    cell: panelShortcutRow
                )
            } else {
                SearchContentView(
                    searchViewModel: searchViewModel,
                    context: .floatingPanel,
                    scope: .library,
                    showsResultsHeader: false,
                    cell: panelShortcutRow
                )
                Divider()

                Picker(selection: $selectedMenu, label: EmptyView()) {
                    Text("Recomendações").tag(0)
                    Text("Favoritos").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)

                if selectedMenu == 0 {
                    RecommendedView()
                } else {
                    FavoritesView(viewModel: AppContainer.shared.makeFavoritesViewModel())
                }
            }
        }
        .frame(width: 400, height: 300)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
    }

    private func panelShortcutRow(shortcut: Shortcut) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(shortcut.name)
                    .font(.system(size: 13, weight: .medium))
                Text(shortcut.keyCombination)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 7)
        .contentShape(Rectangle())
    }
}

#Preview {
    PanelContentView()
        .environmentObject(PanelManager())
}
