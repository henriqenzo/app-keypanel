//
//  SearchViewModel.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import SwiftUI

struct SearchContentView: View {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library
    var showsResultsHeader: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if searchViewModel.isSearching {
                resultsSection
            } else {
                SearchHistoryListView(
                    searchViewModel: searchViewModel,
                    context: context,
                    scope: scope
                )
            }
        }
    }

    // MARK: - Resultados

    @ViewBuilder
    private var resultsSection: some View {
        if showsResultsHeader {
            HStack(spacing: 6) {
                Button(action: {
                    searchViewModel.clearSearch()
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 12, weight: .medium))
                }
                .buttonStyle(.plain)

                Text("Buscando em \"\(scope.title)\"")
                    .font(context == .floatingPanel ? .subheadline : .headline)
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 6)
        }

        if searchViewModel.hasNoResults {
            VStack(spacing: 4) {
                Text("Nenhum atalho encontrado para a sua busca.")
                    .font(.body)
                Text("Tente ampliar o critério de busca.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .padding(.horizontal, 16)
        } else {
            switch context {
            case .floatingPanel:
                // Mesmo padrão compacto (sem descrição) usado em Recomendações e Favoritos
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(searchViewModel.results, id: \.id) { shortcut in
                            FavoritesRowView(shortcut: shortcut, onToggle: {
                                searchViewModel.refreshResults()
                            })
                            .padding(.horizontal, 16)

                            if shortcut.id != searchViewModel.results.last?.id {
                                Divider().padding(.horizontal, 16)
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }

            case .app:
                ShortcutTableView(shortcutsInSelectedCategory: searchViewModel.results)
            }
        }
    }
   
}

// MARK: - Lista de histórico (reutilizada no overlay e no conteúdo inline)

struct SearchHistoryListView: View {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    var body: some View {
        if searchViewModel.recentHistory.isEmpty {
            Text("Explore a biblioteca para começar a buscar atalhos.")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
        } else {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(searchViewModel.recentHistory, id: \.id) { item in
                    Button(action: {
                        searchViewModel.repeatSearch(from: item, in: scope)
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "clock.arrow.circlepath")
                                .font(.system(size: context == .floatingPanel ? 11 : 12))
                                .foregroundColor(.secondary)
                            Text(item.query)
                                .font(.system(size: 13))
                                .foregroundColor(.primary)
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    Divider().padding(.leading, 36)
                }
            }
        }
    }
}
