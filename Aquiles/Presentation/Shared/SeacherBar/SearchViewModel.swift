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

    var title: String {
        switch self {
        case .library:
            return "Biblioteca"
        case .category(let category):
            return category.name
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

    var hasSearchText: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // MARK: - Dependências
    private let historyRepository: HistoryRepositoryProtocol
    private let shortcutRepository: ShortcutRepositoryProtocol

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
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        searchText = trimmed

        guard !trimmed.isEmpty else { clearSearch(); return }

        historyRepository.upsert(query: trimmed)
        loadHistory()

        let found: [Shortcut]
        switch scope {
        case .library:
            found = shortcutRepository.search(query: trimmed)
        case .category(let category):
            found = shortcutRepository.search(query: trimmed).filter {
                $0.category_id == category.id
            }
        }

        results = found
        isSearching = true
        hasNoResults = found.isEmpty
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
        loadHistory()
    }
}
