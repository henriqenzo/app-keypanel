//
//  SeachHistoryOverlayView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 29/06/26.
//

import SwiftUI

/// A caixinha flutuante que mostra a lista de pesquisas recentes logo abaixo da barra de pesquisa. (componetizado)
struct SearchHistoryOverlayView: View {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    // Largura padrão (será substituída pela largura real da barra de busca)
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
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.DS.Background.surface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color.DS.Border.subtle, lineWidth: DS.BorderWidth.regular) // Bordinha ultra fina, igual ao protótipo
        )
        .compositingGroup()
        .shadow(color: Color.DS.Effect.shadowMedium, radius: 8, x: 0, y: 4)
    }
}

/// Modificador (Modifier) que calcula onde colocar a caixinha de histórico na tela e fecha ela caso o usuário clique fora.
struct SearchHistoryOverlayModifier: ViewModifier {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    /// Distância (espaço) entre a barra de busca e a caixinha de histórico
    var verticalGap: CGFloat = 6

    // Armazena o tamanho e posição da barra de busca recebidos do PreferenceKey
    @State private var searchBarFrame: CGRect = .zero

    func body(content: Content) -> some View {
        GeometryReader { containerProxy in
            content
                .coordinateSpace(name: SearchBarView.coordinateSpaceName)
                
                // MARK: - Detectar Clique Fora (Dismiss)
                // Cria uma camada transparente invisível por trás do histórico. Se o usuário clicar
                // em qualquer lugar fora da barra ou do histórico, fecha a caixinha.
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
                
                // MARK: - Desenhar o Histórico no Lugar Certo
                .overlay(alignment: .topLeading) {
                    if searchViewModel.shouldShowHistoryOverlay, searchBarFrame != .zero {
                        // Faz o cálculo matemático para descobrir onde a barra está em relação à janela do app
                        let localX = searchBarFrame.minX - containerProxy.frame(in: .named(SearchBarView.coordinateSpaceName)).minX
                        let localY = searchBarFrame.maxY - containerProxy.frame(in: .named(SearchBarView.coordinateSpaceName)).minY

                        // Renderiza a caixinha aplicando o tamanho correto da barra e a posição calculada
                        SearchHistoryOverlayView(
                            searchViewModel: searchViewModel,
                            context: context,
                            scope: scope,
                            width: searchBarFrame.width
                        )
                        .offset(x: localX, y: localY + verticalGap)
                        .transition(.opacity.combined(with: .move(edge: .top))) // Efeito sutil ao aparecer
                    }
                }
                // Escuta as atualizações de tamanho/posição enviadas pela barra de busca
                .onPreferenceChange(SearchBarFramePreferenceKey.self) { frame in
                    searchBarFrame = frame
                }
        }
        .animation(.easeOut(duration: 0.15), value: searchViewModel.shouldShowHistoryOverlay)
    }
}

extension View {
    /// Extensão prática para anexar o histórico flutuante em qualquer View do projeto de forma simples.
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

/// Canal de comunicação que transporta os dados de tamanho/posição da barra de busca de baixo para cima na árvore de Views.
struct SearchBarFramePreferenceKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
 
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        let next = nextValue()
        if next != .zero {
            value = next
        }
    }
}
