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
    
    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()
    
    @State var selectedMenu: Int = 0
    @State private var refreshID = UUID()

    var body: some View {
        VStack(spacing: 0) {

            // Linha do topo: Barra de pesquisa compacta alinhada com o botão de "Home"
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

            // MARK: - Controle de Telas do Painel Flutuante
            if searchViewModel.isSearching {
                // Caso 1: Busca concluída -> Mostra a lista compacta com os resultados encontrados
                SearchContentView(
                       searchViewModel: searchViewModel,
                       context: .floatingPanel,
                       scope: .library,
                       showsResultsHeader: false
                   )
            } else if searchViewModel.shouldShowHistoryOverlay {
                // Caso 2: Usuário clicou no campo de texto -> Como o painel tem tamanho fixo e pequeno (400x300),
                // o histórico ocupa o corpo inteiro do painel temporariamente, escondendo o menu inferior.
                ScrollView {
                    SearchHistoryListView(
                        searchViewModel: searchViewModel,
                        context: .floatingPanel,
                        scope: .library
                    )
                }
            } else {
                // Caso 3: Estado inicial em repouso -> Mostra o seletor normal entre Recomendações e Favoritos
                Picker(selection: $selectedMenu, label: EmptyView()) {
                    Text("Recomendações").tag(0)
                    Text("Favoritos").tag(1)
                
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
                        .id(refreshID)
                } else {
                    FavoritesView(viewModel: AppContainer.shared.makeFavoritesViewModel(), windowOrigin: .panel)
                        .id(refreshID)
                }
            }//end else
        }
        .frame(width: 400, height: 300)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .onTapGesture {
            // Se o histórico estiver aberto cobrindo o painel e o usuário clicar em qualquer espacinho
            // vazio fora da barra, remove o foco e faz a tela voltar para as Recomendações/Favoritos.
            if searchViewModel.shouldShowHistoryOverlay {
                searchViewModel.dismissHistoryOverlay()
            }
        }
        
        .onReceive(NotificationCenter.default.publisher(for: NSWindow.didBecomeKeyNotification)) { _ in
            self.selectedMenu = 0
            self.refreshID = UUID()
        }
    }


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
