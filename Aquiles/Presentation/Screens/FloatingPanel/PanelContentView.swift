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
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 8)

            //Divider()

            if searchViewModel.isSearching {
                SearchContentView(
                    searchViewModel: searchViewModel,
                    context: .floatingPanel,
                    scope: .library,
                    cell: panelShortcutRow
                )
            } else if searchViewModel.shouldShowHistoryOverlay {
                // Histórico cobre toda a área do painel enquanto a busca
                // está focada (sem texto/resultado ainda). Recomendações e
                // Favoritos ficam ocultos até o usuário sair ou pesquisar.
                ScrollView {
                    SearchHistoryListView(
                        searchViewModel: searchViewModel,
                        context: .floatingPanel,
                        scope: .library
                    )
                }
            } else {
                
                HStack(spacing: 8){
                    
                    Button{
                        selectedMenu = 0
                    }label:{
                        Text("Recomendações")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(selectedMenu == 0 ? .white : .secondary )
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                            .background(
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(selectedMenu == 0 ? Color.black : Color.clear)
                            )
                    }.buttonStyle(.plain)
                    
                    Button{
                        selectedMenu = 1
                    }label:{
                        Text("Favoritos")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(selectedMenu == 1 ? .white : .secondary )
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                            .background(
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(selectedMenu == 1 ? Color.black : Color.clear)
                            )
                    }.buttonStyle(.plain)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 12)
                
                Divider()
                    .padding(.horizontal, 20)
                
                if selectedMenu == 0 {
                    RecommendedView(viewModel: AppContainer.shared.makeRecommendedViewModel())
                } else {
                    FavoritesView(viewModel: AppContainer.shared.makeFavoritesViewModel())
                }
            }//end else
        }
        .frame(width: 400, height: 300)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .onTapGesture {
            // Clique fora da barra (em qualquer área do painel) fecha o histórico,
            // sem afetar busca já confirmada (isSearching) nem o texto digitado.
            if searchViewModel.shouldShowHistoryOverlay {
                searchViewModel.dismissHistoryOverlay()
            }
        }
        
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

            FavoriteButtonView(
                viewModel: AppContainer.shared.makeFavoriteButtonViewModel(shortcutId: shortcut.id)
            )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 7)
        .contentShape(Rectangle())
    }
}

#Preview {
    PanelContentView()
        .environmentObject(PanelManager())
}
