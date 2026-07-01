//
//  SearchViewModel.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import Foundation
import Observation

enum SearchScope {
    case library
    case category(Category)
    case favorites

    var title: String {
        switch self {
        case .library:
            return "Biblioteca"
        case .category(let category):
            return category.name
        case .favorites:
            return "Favoritos"
        }
    }
}

@Observable
final class SearchViewModel {

    // MARK: - Estado público
    var searchText: String = ""
    var results: [Shortcut] = []
    var recentHistory: [History] = []
    var isSearching: Bool = false
    var hasNoResults: Bool = false

    /// Indica se a barra de busca está focada (clicada).
    /// Usado apenas para controlar a exibição do overlay/seção de histórico —
    /// não interfere na lógica de busca ou persistência.
    var isFocused: Bool = false

    /// true quando o histórico deve ser exibido (cobrindo o restante do conteúdo):
    /// usuário focou a barra mas ainda não submeteu uma busca.
    var shouldShowHistoryOverlay: Bool {
        let result = isFocused && !isSearching
        return result
    }

    var hasSearchText: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // MARK: - Dependências
    private let historyRepository: HistoryRepositoryProtocol
    private let shortcutRepository: ShortcutRepositoryProtocol

    // MARK: - Estado privado

    /// Guarda o escopo da última busca confirmada, para permitir recarregar
    /// os resultados (ex: após favoritar/desfavoritar) sem precisar que a
    /// View repasse o scope de novo.
    private var lastScope: SearchScope = .library

    // MARK: - Init
    init(
        historyRepository: HistoryRepositoryProtocol,
        shortcutRepository: ShortcutRepositoryProtocol
    ) {
        self.historyRepository = historyRepository
        self.shortcutRepository = shortcutRepository
        loadHistory()
    }

    // MARK: - Histórico

    func loadHistory() {
        recentHistory = historyRepository.fetchRecent(limit: 5)
    }

    // MARK: - Busca

    func submitSearch(in scope: SearchScope = .library) {
        search(query: searchText, in: scope)
    }

    func search(query: String, in scope: SearchScope = .library) {
        lastScope = scope

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        searchText = trimmed

        guard !trimmed.isEmpty else { clearSearch(); return }

        historyRepository.upsert(query: trimmed)
        loadHistory()

        let found = fetchResults(for: trimmed, in: scope)

        results = found
        isSearching = true
        hasNoResults = found.isEmpty
    }

    /// Reexecuta a busca atual (mesmo texto e escopo), sem duplicar entrada
    /// no histórico. Usado quando o estado de um atalho muda enquanto os
    /// resultados de busca estão na tela (ex: favoritar/desfavoritar).
    func refreshResults() {
        guard isSearching, !searchText.isEmpty else { return }

        let found = fetchResults(for: searchText, in: lastScope)
        results = found
        hasNoResults = found.isEmpty
    }

    private func fetchResults(for query: String, in scope: SearchScope) -> [Shortcut] {
        switch scope {
        case .library:
            return shortcutRepository.search(query: query)
        case .category(let category):
            return shortcutRepository.search(query: query).filter {
                $0.category_id == category.id
            }
        case .favorites:
            return shortcutRepository.search(query: query).filter {
                $0.favorited
            }
        }
    }

    // MARK: - Repetir do histórico

    func repeatSearch(from history: History, in scope: SearchScope = .library) {
        search(query: history.query, in: scope)
    }

    // MARK: - Limpar

    func clearSearch(keepingText: Bool = false) {
        if !keepingText {
            searchText = ""
        }
        results = []
        isSearching = false
        hasNoResults = false
        isFocused = false
        loadHistory()
    }


    /// Fecha o overlay de histórico sem limpar texto/resultados de uma busca já confirmada.
    /// Usado quando o usuário clica fora da barra de busca.
    func dismissHistoryOverlay() {
        isFocused = false
    }
}
