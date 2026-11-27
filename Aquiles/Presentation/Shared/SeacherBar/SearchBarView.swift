//
//  SearchBarView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import SwiftUI

//enum que diz se vai se comportar no painel ou no app normal
enum SearchBarContext {
    case floatingPanel
    case app
}

/// componente da barra de pesquisa visual
struct SearchBarView: View {
    
    // @Bindable porque a barra precisa ler E escrever no viewModel
    // Cada tela que usa essa view injeta sua PRÓPRIA instância de SearchViewModel (ver AppView/PanelContentView),
    // então o estado de uma busca nunca vaza pra outra tela.
    @Bindable var viewModel: SearchViewModel
    
    var context: SearchBarContext = .app
    
    // Define ONDE a busca vai filtrar (biblioteca inteira, uma categoria, ou favoritos).
    var scope: SearchScope = .library
    
    
    //  Controle do foco do teclado nativo do sistema. Esse foco é LOCAL a esta view, e fica sincronizado (nos .onChange lá embaixo)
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
                .foregroundStyle(Color.DS.Icon.primary)
            
            // Campo de digitação
            TextField(placeholder, text: $viewModel.searchText, onEditingChanged: { editing in
                if editing {
                    viewModel.isSearchFieldFocused = true
                }
            })
            .textFieldStyle(.plain)
            .font(.system(size: fontSize))
            .foregroundStyle(Color.DS.Content.primary)
            .focused($isTextFieldFocused)
            .onSubmit {
                viewModel.submitSearch(in: scope) // Busca ao apertar Enter, usando o scope desta tela
            }
            
            // Botão "X" para limpar o texto (só aparece se tiver algo escrito)
            if viewModel.hasSearchText {
                Button(action: {
                    viewModel.clearSearch()
                    isTextFieldFocused = false // tira o foco do teclado ao limpar
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: iconSize, weight: .medium))
                        .foregroundStyle(Color.DS.Icon.primary)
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
                        .fill(Color.DS.Background.field)
                        .overlay(
                            Capsule()
                                .strokeBorder(Color.DS.Border.strong, lineWidth: DS.BorderWidth.regular)
                        )
                } else {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color.DS.Background.surface)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(Color.DS.Border.strong, lineWidth: DS.BorderWidth.regular)
                        )
                }
            }
                .onTapGesture {
                    // Clicar em qualquer parte do fundo da barra (não só no texto) também ativa o foco/histórico
                    viewModel.isSearchFieldFocused = true
                }
        )
        // MARK: - Compartilhamento de Posição da Barra
        // Descobre o tamanho e a posição exata da barra na tela, permitindo posicionar o histórico flutuante logo abaixo dela.
        .background(
            GeometryReader { proxy in
                Color.clear
                    .preference(
                        key: SearchBarFramePreferenceKey.self,
                        value: proxy.frame(in: .named(SearchBarView.coordinateSpaceName))
                    )
            }
        )
        // Mantém o estado de foco do campo de texto e do ViewModel sempre sincronizados.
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
    
    //  pra saber exatamente onde a barra está, e assim posicionar o overlay de histórico logo abaixo dela.
    static let coordinateSpaceName = "aquilesSearchBarSpace"
}

// MARK: - Toolbar da Busca
/// Título usado nas telas que possuem a Search Bar na toolbar.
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


// É essa struct que efetivamente coloca a SearchBarView (context: .app) dentro da toolbar
// nativa do macOS, em cada tela que chama .toolbar { SearchBarToolbarItem(...) } (ver ShortcutView e AppView).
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
