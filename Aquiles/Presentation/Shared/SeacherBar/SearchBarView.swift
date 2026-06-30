//
//  SearchBarView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import SwiftUI

enum SearchBarContext {
    case floatingPanel
    case app
}

struct SearchBarView: View {
    
    @Bindable var viewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library
    
    @FocusState private var isTextFieldFocused: Bool
    
    private var fontSize: CGFloat {
        context == .floatingPanel ? 13 : 14
    }
    
    private var iconSize: CGFloat {
        context == .floatingPanel ? 13 : 15
    }
    
    private var verticalPadding: CGFloat {
        context == .floatingPanel ? 6 : 8
    }
    
    private var horizontalPadding: CGFloat {
        context == .floatingPanel ? 8 : 10
    }
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: iconSize, weight: .medium))
                .foregroundColor(.secondary)
            
            TextField(placeholder, text: $viewModel.searchText, onEditingChanged: { editing in
                if editing {
                    viewModel.isFocused = true
                }
            })
            .textFieldStyle(.plain)
            .font(.system(size: fontSize))
            .focused($isTextFieldFocused)
            .onSubmit {
                viewModel.submitSearch(in: scope)
            }
            
            if viewModel.hasSearchText {
                Button(action: {
                    viewModel.clearSearch()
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
                    Capsule() 
                        .fill(.ultraThinMaterial)
                        .overlay(
                            Capsule()
                                .strokeBorder(Color.secondary.opacity(0.15), lineWidth: 1)
                        )
                } else {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .strokeBorder(Color.clear, lineWidth: 1)
                        )
                }
                
            }
        )
        
        .background(
            GeometryReader { proxy in
                Color.clear
                    .preference(
                        key: SearchBarFramePreferenceKey.self,
                        value: proxy.frame(in: .named(SearchBarView.coordinateSpaceName))
                    )
            }
        )
        .onChange(of: isTextFieldFocused) { _, focused in
            if focused {
                viewModel.isFocused = true
            }
        }
        .onChange(of: viewModel.isFocused) { _, focused in
            if isTextFieldFocused != focused {
                isTextFieldFocused = focused
            }
        }
        // Fallback adicional: simultaneousGesture NÃO consome o toque do TextField,
        // então dispara mesmo quando o clique acontece em cima do campo de texto
        // (diferente de onTapGesture, que é "roubado" pelo TextField).
        .simultaneousGesture(
            TapGesture().onEnded {
                viewModel.isFocused = true
            }
        )
    }
    
    private var placeholder: String {
        context == .floatingPanel ? "Buscar" : "Buscar atalho"
    }
    
    /// Nome do coordinate space compartilhado com `SearchHistoryOverlayModifier`,
    /// usado para medir a posição real da barra de busca na tela.
    static let coordinateSpaceName = "aquilesSearchBarSpace"
}

#Preview {
    VStack(spacing: 16) {
        SearchBarView(viewModel: SearchViewModel(
            historyRepository: HistoryRepository(modelContext: PreviewMockContainer.context),
            shortcutRepository: ShortcutRepository(modelContext: PreviewMockContainer.context)
        ), context: .floatingPanel)
        .frame(width: 280)
        
        SearchBarView(viewModel: SearchViewModel(
            historyRepository: HistoryRepository(modelContext: PreviewMockContainer.context),
            shortcutRepository: ShortcutRepository(modelContext: PreviewMockContainer.context)
        ), context: .app)
        .frame(width: 400)
    }
    .padding()
}
