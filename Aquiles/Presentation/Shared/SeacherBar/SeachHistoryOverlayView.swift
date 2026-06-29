//
//  SeachHistoryOverlayView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 29/06/26.
//

import SwiftUI

struct SearchHistoryOverlayView: View {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    // Largura do overlay
    var width: CGFloat = 260

    var body: some View {
        ScrollView {
            SearchHistoryListView(
                searchViewModel: searchViewModel,
                context: context,
                scope: scope
            )
        }
        .frame(width: width)
        .frame(maxHeight: 280)
        .fixedSize(horizontal: false, vertical: true)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.regularMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.secondary.opacity(0.15), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 6)
    }
}

// Modificador de conveniência: anexa o mini overlay de histórico,
// alinhado ao topo-direito (mesma posição da barra de busca na toolbar),
// e fecha automaticamente ao clicar fora.
struct SearchHistoryOverlayModifier: ViewModifier {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library
    var width: CGFloat = 260

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .topTrailing) {
                if searchViewModel.shouldShowHistoryOverlay {
                    SearchHistoryOverlayView(
                        searchViewModel: searchViewModel,
                        context: context,
                        scope: scope,
                        width: width
                    )
                    .padding(.top, 6)
                    .padding(.trailing, 16)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .zIndex(1)
                }
            }
            .background(alignment: .topLeading) {
                // Área invisível que cobre a janela; clicar fora do overlay fecha o histórico.
                if searchViewModel.shouldShowHistoryOverlay {
                    Color.black.opacity(0.0001)
                        .ignoresSafeArea()
                        .onTapGesture {
                            searchViewModel.dismissHistoryOverlay()
                        }
                }
            }
            .animation(.easeOut(duration: 0.15), value: searchViewModel.shouldShowHistoryOverlay)
    }
}

extension View {
    // Exibe o mini overlay de histórico de busca por cima do conteúdo,
    // no canto superior direito, quando a barra de busca estiver focada.
    func searchHistoryOverlay(
        viewModel: SearchViewModel,
        context: SearchBarContext = .app,
        scope: SearchScope = .library,
        width: CGFloat = 260
    ) -> some View {
        modifier(
            SearchHistoryOverlayModifier(
                searchViewModel: viewModel,
                context: context,
                scope: scope,
                width: width
            )
        )
    }
}
