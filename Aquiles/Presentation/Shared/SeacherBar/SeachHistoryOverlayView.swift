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

    // Largura do overlay (por padrão acompanha a largura real da barra de busca)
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
       
        .compositingGroup()
    }
}

// Modificador de conveniência: anexa o mini overlay de histórico,
// ancorado exatamente embaixo da barra de busca real (usando a posição
// publicada por SearchBarView via SearchBarFramePreferenceKey),
// e fecha automaticamente ao clicar fora.
struct SearchHistoryOverlayModifier: ViewModifier {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    /// Gap vertical entre a barra de busca e o topo do overlay
    var verticalGap: CGFloat = 6

    @State private var searchBarFrame: CGRect = .zero

    func body(content: Content) -> some View {
        GeometryReader { containerProxy in
            content
                .coordinateSpace(name: SearchBarView.coordinateSpaceName)
                // Catcher invisível: precisa ser .overlay (acima do conteúdo),
                // não .background, senão Lists/ScrollViews/Tables do conteúdo
                // principal "roubam" o toque antes dele chegar até aqui.
                .overlay {
                    if searchViewModel.shouldShowHistoryOverlay {
                        Color.black.opacity(0.0001)
                            .ignoresSafeArea()
                            .contentShape(Rectangle())
                            .onTapGesture {
                                searchViewModel.dismissHistoryOverlay()
                            }
                    }
                }
                .overlay(alignment: .topLeading) {
                    if searchViewModel.shouldShowHistoryOverlay, searchBarFrame != .zero {
                        // Posição local = frame global da barra de busca menos a origem
                        // do container (que mede a si mesmo no mesmo coordinate space).
                        let localX = searchBarFrame.minX - containerProxy.frame(in: .named(SearchBarView.coordinateSpaceName)).minX
                        let localY = searchBarFrame.maxY - containerProxy.frame(in: .named(SearchBarView.coordinateSpaceName)).minY

                        SearchHistoryOverlayView(
                            searchViewModel: searchViewModel,
                            context: context,
                            scope: scope,
                            width: searchBarFrame.width
                        )
                        .offset(x: localX, y: localY + verticalGap)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                }
                .onPreferenceChange(SearchBarFramePreferenceKey.self) { frame in
                    searchBarFrame = frame
                }
        }
        .animation(.easeOut(duration: 0.15), value: searchViewModel.shouldShowHistoryOverlay)
    }
}

extension View {
    // Exibe o mini overlay de histórico de busca por cima do conteúdo,
    // ancorado dinamicamente embaixo da barra de busca, quando ela
    // estiver focada.
    func searchHistoryOverlay(
        viewModel: SearchViewModel,
        context: SearchBarContext = .app,
        scope: SearchScope = .library
    ) -> some View {
        modifier(
            SearchHistoryOverlayModifier(
                searchViewModel: viewModel,
                context: context,
                scope: scope
            )
        )
    }
}

///  Criado para permitir que o overlay de histórico se posicione
struct SearchBarFramePreferenceKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
 
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        let next = nextValue()
        if next != .zero {
            value = next
        }
    }
}
 
