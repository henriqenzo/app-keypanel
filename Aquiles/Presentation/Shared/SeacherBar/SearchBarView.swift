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

            TextField(placeholder, text: $viewModel.searchText)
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
            RoundedRectangle(cornerRadius: context == .floatingPanel ? 8 : 10)
                .fill(Color(nsColor: .controlBackgroundColor))
                .overlay(
                    RoundedRectangle(cornerRadius: context == .floatingPanel ? 8 : 10)
                        .strokeBorder(Color.secondary.opacity(0.2), lineWidth: 1)
                )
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
    }

    private var placeholder: String {
        context == .floatingPanel ? "Buscar" : "Buscar atalho"
    }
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
