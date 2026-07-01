//
//  SearchViewModel.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 26/06/26.
//

import Foundation
import Observation

/// Indica em qual lugar do app a busca deve filtrar os atalhos (Na biblioteca inteira, em uma categoria ou nos favoritos).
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

/// Gerenciador central da busca. Controla o texto digitado, os resultados encontrados e o histórico.
@Observable
final class SearchViewModel {

    // MARK: - Estado da Interface
    var searchText: String = ""         // Texto que o usuário está digitando
    var results: [Shortcut] = []        // Lista de atalhos encontrados
    var recentHistory: [History] = []   // Lista de pesquisas recentes
    var isSearching: Bool = false       // Indica se uma busca foi confirmada e está na tela
    var hasNoResults: Bool = false      // Fica 'true' se a busca não encontrar nenhum atalho

    /// Diz se o campo de texto da barra de busca está ativo/clicado.
    var isFocused: Bool = false

    /// Controla quando o histórico deve aparecer: apenas quando o usuário clica na barra, mas ainda não digitou/pesquisou nada.
    var shouldShowHistoryOverlay: Bool {
        let result = isFocused && !isSearching
        return result
    }

    /// Verifica se o usuário de fato digitou algo válido (ignora espaços em branco).
    var hasSearchText: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // MARK: - Conexão com o Banco de Dados (Repositories)
    private let historyRepository: HistoryRepositoryProtocol
    private let shortcutRepository: ShortcutRepositoryProtocol

    // MARK: - Estado Interno/privado
    /// Salva qual foi o último escopo usado (ex: se o usuário buscou dentro de uma categoria específica).
    private var lastScope: SearchScope = .library

    // MARK: - Inicialização
    init(
        historyRepository: HistoryRepositoryProtocol,
        shortcutRepository: ShortcutRepositoryProtocol
    ) {
        self.historyRepository = historyRepository
        self.shortcutRepository = shortcutRepository
        loadHistory() // Carrega o histórico assim que o gerenciador é criado
    }

    // MARK: - Funções do Histórico

    /// Pede ao banco de dados as últimas 5 pesquisas e atualiza a lista da tela.
    func loadHistory() {
        recentHistory = historyRepository.fetchRecent(limit: 5)
    }

    // MARK: - Funções de Busca

    /// Executa a busca usando o texto atual do campo quando o usuário aperta "Enter".
    func submitSearch(in scope: SearchScope = .library) {
        search(query: searchText, in: scope)
    }

    /// Realiza a busca de fato: limpa espaços inúteis, salva o termo no histórico e filtra os atalhos.
    func search(query: String, in scope: SearchScope = .library) {
        lastScope = scope

        // Remove espaços em branco do início e do fim
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        searchText = trimmed

        // Se o usuário tentar buscar algo vazio, limpa tudo e para por aqui
        guard !trimmed.isEmpty else { clearSearch(); return }

        // Salva ou atualiza o termo pesquisado no banco de dados
        historyRepository.upsert(query: trimmed)
        loadHistory() // Atualiza a lista visual do histórico

        // Busca os atalhos correspondentes no banco
        let found = fetchResults(for: trimmed, in: scope)

        results = found
        isSearching = true
        hasNoResults = found.isEmpty
    }

    /// Atualiza os resultados da pesquisa atual sem criar uma nova linha no histórico.
    /// Útil se o usuário favoritar um atalho dentro da tela de resultado e a lista precisar se atualizar.
    func refreshResults() {
        guard isSearching, !searchText.isEmpty else { return }

        let found = fetchResults(for: searchText, in: lastScope)
        results = found
        hasNoResults = found.isEmpty
    }

    /// Filtra a lista de atalhos recebida do banco de dados com base no escopo escolhido.
    private func fetchResults(for query: String, in scope: SearchScope) -> [Shortcut] {
        switch scope {
        case .library:
            // Busca na biblioteca inteira
            return shortcutRepository.search(query: query)
        case .category(let category):
            // Busca geral, mas filtra para manter só os atalhos dessa categoria
            return shortcutRepository.search(query: query).filter {
                $0.category_id == category.id
            }
        case .favorites:
            // Busca geral, mas filtra para manter apenas os que estão favoritados
            return shortcutRepository.search(query: query).filter {
                $0.favorited
            }
        }
    }

    // MARK: - Funções Auxiliares

    /// Executa uma busca novamente quando o usuário clica em um item do histórico recente.
    func repeatSearch(from history: History, in scope: SearchScope = .library) {
        search(query: history.query, in: scope)
    }

    /// Reseta todos os estados da busca, limpando o texto e fechando os resultados da tela.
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

    /// Apenas fecha a caixinha/overlay de histórico sem apagar os resultados de uma busca que já está na tela.
    func dismissHistoryOverlay() {
        isFocused = false
    }
}
