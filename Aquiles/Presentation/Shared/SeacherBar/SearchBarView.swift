//
//  SearchBarView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import SwiftUI

/// Controla o visual da barra: se ela está no painel flutuante ou no app principal.
enum SearchBarContext {
    case floatingPanel
    case app
}

/// componente da barra de pesquisa visual
struct SearchBarView: View {
    
    @Bindable var viewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library
    
    // Controle do foco do teclado nativo do sistema
    @FocusState private var isTextFieldFocused: Bool
    
    // MARK: - Ajustes Visuais Dinâmicos
    // Os tamanhos mudam sozinhos dependendo de onde a barra está inserida (.app ou .floatingPanel)
    private var fontSize: CGFloat {
        context == .floatingPanel ? 13 : 14
    }
    
    private var iconSize: CGFloat {
        context == .floatingPanel ? 13 : 15
    }
    
    private var verticalPadding: CGFloat {
        context == .floatingPanel ? 6 : 4
    }
    
    private var horizontalPadding: CGFloat {
        context == .floatingPanel ? 8 : 10
    }
    
    var body: some View {
        HStack(spacing: 6) {
            // Ícone de Lupa
            Image(systemName: "magnifyingglass")
                .font(.system(size: iconSize, weight: .medium))
                .foregroundColor(.secondary)
            
            // Campo de digitação
            TextField(placeholder, text: $viewModel.searchText, onEditingChanged: { editing in
                if editing {
                    viewModel.isSearchFieldFocused = true
                }
            })
            .textFieldStyle(.plain)
            .font(.system(size: fontSize))
            .focused($isTextFieldFocused)
            .onSubmit {
                viewModel.submitSearch(in: scope) // Busca ao apertar Enter
            }
            
            // Botão "X" para limpar o texto (só aparece se tiver algo escrito)
            if viewModel.hasSearchText {
                Button(action: {
                    viewModel.clearSearch()
                    isTextFieldFocused = false
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: iconSize, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .buttonStyle(.plain)
                .help("Limpar busca")
            }
        }
        .padding(.vertical, verticalPadding)
        .padding(.horizontal, horizontalPadding)
        .background(
            Group {
                if context == .floatingPanel {
                    // Estilo em formato de pílula para o painel flutuante
                    Capsule()
                        .fill(.ultraThinMaterial)
                        .overlay(
                            Capsule()
                                .strokeBorder(.primary, lineWidth: 1)
                              //  .strokeBorder(Color.secondary.opacity(0.15), lineWidth: 1)
                        )
                } else {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(Color(nsColor: .controlBackgroundColor))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(Color.primary, lineWidth: 1)
                            )
                }
            }
                .onTapGesture { // <- gesture movido pra cá
                          viewModel.isSearchFieldFocused = true
                      }
        )
        // MARK: - Compartilhamento de Posição da Barra
        // Descobre o tamanho e a posição exata da barra na tela e envia essa informação
        // para o PreferenceKey, permitindo posicionar o histórico flutuante logo abaixo dela.
        .background(
            GeometryReader { proxy in
                Color.clear
                    .preference(
                        key: SearchBarFramePreferenceKey.self,
                        value: proxy.frame(in: .named(SearchBarView.coordinateSpaceName))
                    )
            }
        )
        // Mantém o estado de foco do campo de texto e do ViewModel sempre sincronizados
        .onChange(of: isTextFieldFocused) { _, focused in
            if focused {
                viewModel.isSearchFieldFocused = true
            }
        }
        .onChange(of: viewModel.isSearchFieldFocused) { _, focused in
            if isTextFieldFocused != focused {
                isTextFieldFocused = focused
            }
        }
    }
    
    private var placeholder: String {
        context == .floatingPanel ? "Buscar" : "Buscar atalho"
    }
    
    /// Nome do espaço de coordenadas usado para medir a posição da barra na tela.
    static let coordinateSpaceName = "aquilesSearchBarSpace"
}

// MARK: - Toolbar da Busca

/// Título usado nas telas que possuem a Search Bar na toolbar.
/// Ele fica separado do `navigationTitle` porque, no macOS, a combinação de
/// `NavigationSplitView` + toolbar customizada pode esconder ou deslocar o título nativo.
struct SearchScreenTitleToolbarItem: ToolbarContent {
    let title: String

    var body: some ToolbarContent {
        if #available(macOS 26.0, *) {
            ToolbarItem(placement: .navigation) {
                Text(title)
                    .font(.system(size: 18, weight: .bold, design: .serif))
                    .padding(.leading, 12)
                    .fixedSize()
            }
            .sharedBackgroundVisibility(.hidden)
        } else {
            ToolbarItem(placement: .navigation) {
                Text(title)
                    .font(.title3.weight(.semibold))
                    .fixedSize()
            }
        }
    }
}

/// Item de toolbar que posiciona a Search Bar no canto direito da janela.
/// Recebe sempre o ViewModel da tela atual, preservando o isolamento entre Biblioteca,
/// Favoritos, Categorias e Painel Flutuante.
struct SearchBarToolbarItem: ToolbarContent {
    let viewModel: SearchViewModel
    let scope: SearchScope
    var trailingPadding: CGFloat = 25

    var body: some ToolbarContent {
        if #available(macOS 26.0, *) {
            ToolbarItemGroup(placement: .primaryAction) {
                Spacer()
                SearchBarView(viewModel: viewModel, context: .app, scope: scope)
                    .frame(width: 260)
                    .padding(.trailing, trailingPadding)
            }
            .sharedBackgroundVisibility(.hidden)
        } else {
            ToolbarItemGroup(placement: .primaryAction) {
                Spacer()
                SearchBarView(viewModel: viewModel, context: .app, scope: scope)
                    .frame(width: 260)
                    .padding(.trailing, trailingPadding)
            }
        }
    }
}
