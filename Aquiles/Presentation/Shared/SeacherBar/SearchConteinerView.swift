//
//  SearchContentView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import SwiftUI

/// Tela que gerencia o conteúdo principal da busca.
/// Se o usuário está buscando algo, mostra os resultados. Se não está, mostra a lista estática de histórico.
struct SearchContentView: View {
    // Recebe o MESMO viewModel da tela que está chamando (Biblioteca, Favoritos, Categoria...),
    // por isso não cria a própria SearchBarView aqui — só reage ao estado dela.
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library
    var showsResultsHeader: Bool = true // Controla se exibe ou não o título "Buscando em..."

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Decide entre mostrar resultados de busca já confirmada (Enter/histórico)
            // ou a lista de histórico, com base em searchViewModel.isSearching
            if searchViewModel.isSearching {
                resultsSection // Mostra os resultados encontrados
            } else {
                // Se a busca ainda não foi confirmada, o conteúdo vira o histórico.
                // No app principal ele normalmente aparece como overlay; no painel flutuante ocupa o corpo.
                SearchHistoryListView(
                    searchViewModel: searchViewModel,
                    context: context,
                    scope: scope
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    // MARK: - Seção de Resultados
    @ViewBuilder
    private var resultsSection: some View {
        // Título superior com botão de voltar (limpar busca)
        if showsResultsHeader {
            HStack(spacing: 6) {
                // Botão "voltar": não navega, apenas chama clearSearch() no viewModel,
                // que reseta a busca e faz a tela voltar a mostrar o conteúdo normal (sem resultados).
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

        // Estado Vazio: Texto exibido se nada for encontrado.
        if searchViewModel.hasNoResults {
            // O estado vazio ocupa a área abaixo da Search Bar.
            VStack(spacing: 4){
                
                Image("semAtalhos")
                    .renderingMode(.template)
                    .foregroundStyle(Color.DS.Content.primary)

                Text("Nenhum atalho encontrado.")
                    .font(.system(size: 16,
                                   weight: .bold,
                                   design: .serif))
                    .foregroundStyle(Color.DS.Content.secondary)

                Text("Verifique a ortografia ou tente pesquisar usando termos mais simples.")
                    .font(.body)
                    .foregroundStyle(Color.DS.Content.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        } else {
            // Se encontrou atalhos, escolhe o layout com base no contexto (Painel Flutuante ou App Principal).
            switch context {
            case .floatingPanel:
                // Layout compacto em lista simples usado no painel flutuante
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(searchViewModel.results, id: \.id) { shortcut in
                            FavoritesRowView(shortcut: shortcut, onToggle: {
                                searchViewModel.refreshResults()
                            })
                            .padding(.horizontal, 16)

                            if shortcut.id != searchViewModel.results.last?.id {
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }

            case .app:
                // Layout em tabela completa usado na janela principal do macOS
                // Contador de resultados também vem direto de searchViewModel.results.count
                Text("\(searchViewModel.results.count) resultado\(searchViewModel.results.count == 1 ? "" : "s") encontrado\(searchViewModel.results.count == 1 ? "" : "s")")
                    .font(.subheadline)
                    .foregroundStyle(Color.DS.Content.secondary)
                    .padding(.horizontal, 16)
                    .padding(.top, showsResultsHeader ? 0 : 16)
                    .padding(.bottom, 8)
                
                ShortcutTableView(shortcuts: searchViewModel.results)
            }
        }
    }
}

// MARK: - Lista do Histórico (Reutilizável)
struct SearchHistoryListView: View {
    var searchViewModel: SearchViewModel
    var context: SearchBarContext = .app
    var scope: SearchScope = .library

    var body: some View {
        // recentHistory vem do banco (via searchViewModel.loadHistory()), carregado na init do viewModel
        if searchViewModel.recentHistory.isEmpty {
            // Mensagem caso o histórico esteja limpo
            Text("Explore a biblioteca para começar a buscar atalhos.")
                .font(.caption)
                .foregroundStyle(Color.DS.Content.secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
        } else {
            // Lista com os itens do histórico recente
            VStack(alignment: .leading, spacing: 0) {
                ForEach(searchViewModel.recentHistory, id: \.id) { item in
                    Button(action: {
                        // Clicar num item do histórico dispara a mesma busca de novo, no scope desta tela
                        searchViewModel.repeatSearch(from: item, in: scope) // Repete a busca ao clicar na linha
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "clock.arrow.circlepath")
                                .font(.system(size: context == .floatingPanel ? 11 : 12))
                                .foregroundStyle(Color.DS.Content.secondary)
                            Text(item.query)
                                .font(.system(size: 13))
                                .foregroundStyle(Color.DS.Content.primary)
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                
                }
            }
        }
    }
}
