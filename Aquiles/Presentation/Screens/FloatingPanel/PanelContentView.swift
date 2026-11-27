//
//  PanelContentView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

/// O conteúdo visual interno do mini painel flutuante compacto (janela menor ativada por atalho do teclado).
struct PanelContentView: View {
    
    @EnvironmentObject var panelManager: PanelManager
    
    // ViewModel de busca exclusivo do painel flutuante — isolado do da janela principal (AppView),
    // então digitar aqui não afeta a busca da Biblioteca/Favoritos e vice-versa.
    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()
    
    @State var selectedMenu: Int = 0
    @State private var refreshID = UUID()

    var body: some View {
        VStack(spacing: 0) {

            // Linha do topo: Barra de pesquisa compacta alinhada com o botão de "Home"
            HStack(spacing: 8) {
                Button {
                    panelManager.closePanel()
                } label: {
                    Image(systemName: "x.circle.fill")
                        .foregroundStyle(Color.DS.Content.secondary)
                }
                .buttonStyle(.plain)
                
                // context: .floatingPanel muda o visual pra pílula compacta; scope: .library porque
                // o painel sempre busca na biblioteca inteira (não tem conceito de categoria aqui).
                SearchBarView(viewModel: searchViewModel, context: .floatingPanel, scope: .library)
                    .frame(maxWidth: .infinity)

                Button {
                    panelManager.showApp()
                } label: {
                    Image(systemName: "house")
                        .foregroundStyle(Color.DS.Icon.primary)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 8)

            panelBody
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .frame(width: 400, height: 300, alignment: .top)
        // Figma › Material/Popover: branco sólido no claro, #1E1E20 a 94% no escuro (deixa o blur aparecer de leve)
        .background(Color.DS.Material.popover)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        // Clicar em qualquer lugar do painel (fora da barra) fecha o histórico flutuante, se estiver aberto
        .onTapGesture {
            if searchViewModel.shouldShowHistoryOverlay {
                searchViewModel.dismissHistoryOverlay()
            }
        }
        // Toda vez que a janela do painel volta a ficar em foco (reabre pelo atalho), a busca é zerada
        .onReceive(NotificationCenter.default.publisher(for: NSWindow.didBecomeKeyNotification)) { _ in
            self.selectedMenu = 0
            self.refreshID = UUID()
            searchViewModel.reset()
        }
    }

    // Aqui o corpo do painel troca de conteúdo com base no estado da busca, em 3 níveis:
    // 1) isSearching → resultados da busca confirmada
    // 2) shouldShowHistoryOverlay → lista de histórico (campo focado, ainda sem busca confirmada)
    // 3) nenhum dos dois → conteúdo normal do painel (recomendações/favoritos)
    @ViewBuilder
    private var panelBody: some View {
        if searchViewModel.isSearching {
            SearchContentView(
                searchViewModel: searchViewModel,
                context: .floatingPanel,
                scope: .library,
                showsResultsHeader: false
            )
        } else if searchViewModel.shouldShowHistoryOverlay {
            ScrollView {
                SearchHistoryListView(
                    searchViewModel: searchViewModel,
                    context: .floatingPanel,
                    scope: .library
                )
            }
        } else {
            mainPanelContent
        }
    }

    private var mainPanelContent: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Button {
                    selectedMenu = 0
                } label: {
                    Text("Recomendações")
                        .font(.system(size: 14, weight: .semibold, design: .serif))
                        .foregroundStyle(selectedMenu == 0 ? Color.DS.Content.inverse : Color.DS.Content.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(selectedMenu == 0 ? Color.DS.Background.emphasis : Color.clear)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)

                Button {
                    selectedMenu = 1
                } label: {
                    Text("Favoritos")
                        .font(.system(size: 14, weight: .semibold, design: .serif))
                        .foregroundStyle(selectedMenu == 1 ? Color.DS.Content.inverse : Color.DS.Content.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(selectedMenu == 1 ? Color.DS.Background.emphasis : Color.clear)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 12)

            DSDivider()
                .padding(.horizontal, 20)

            if selectedMenu == 0 {
                RecommendedView(viewModel: AppContainer.shared.makeRecommendedViewModel())
                    .id(refreshID)
            } else {
                FavoritesView(viewModel: AppContainer.shared.makeFavoritesViewModel(), windowOrigin: .panel)
                    .id(refreshID)
            }
        }
    }
}

#Preview {
    PanelContentView()
        .environmentObject(PanelManager())
}
