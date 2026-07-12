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

/// Gerenciador da busca de uma tela.
/// Cada superfície que possui Search Bar deve criar sua própria instância para evitar vazamento de estado entre telas.
@Observable
final class SearchViewModel {

    // MARK: - Estado da Interface
    /// Texto atual do campo. Ele pertence somente à tela que criou este ViewModel.
    var searchText: String = ""

    /// Resultado da última busca confirmada com Enter ou clique no histórico.
    var results: [Shortcut] = []

    /// Histórico recente é compartilhado no banco, mas a exibição dele é controlada por cada tela.
    var recentHistory: [History] = []

    /// `true` quando a tela deve trocar seu conteúdo principal pelos resultados da busca.
    var isSearching: Bool = false

    /// Diz se o campo de texto da barra de busca desta tela está ativo.
    var isSearchFieldFocused: Bool = false

    /// O histórico aparece somente quando o usuário iniciou a interação, mas ainda não digitou nem confirmou uma busca.
    var shouldShowHistoryOverlay: Bool {
        isSearchFieldFocused && !isSearching && !hasSearchText
    }

    /// Verifica se o usuário de fato digitou algo válido (ignora espaços em branco).
    var hasSearchText: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// Estado vazio derivado dos resultados.
    /// Assim não existe uma flag manual que possa ficar desatualizada.
    var hasNoResults: Bool {
        isSearching && results.isEmpty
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

        // Busca os atalhos correspondentes no escopo atual.
        // O escopo evita duplicar ViewModels para biblioteca, favoritos e categoria.
        let found = fetchResults(for: trimmed, in: scope)

        // Depois do Enter, a Search Bar perde foco para não manter o histórico aberto.
        isSearchFieldFocused = false
        isSearching = true
        results = found
    }

    /// Atualiza os resultados da pesquisa atual sem criar uma nova linha no histórico.
    /// Útil se o usuário favoritar um atalho dentro da tela de resultado e a lista precisar se atualizar.
    func refreshResults() {
        guard isSearching, !searchText.isEmpty else { return }

        let found = fetchResults(for: searchText, in: lastScope)
        results = found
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
    func reset() {
        searchText = ""
        results = []
        isSearching = false
        isSearchFieldFocused = false
        loadHistory()
    }

    /// Ação semântica usada pelo botão "X" da Search Bar.
    /// Hoje ela faz um reset completo para voltar a tela ao estado inicial.
    func clearSearch() {
        reset()
    }

    /// Apenas fecha a caixinha/overlay de histórico sem apagar os resultados de uma busca que já está na tela.
    func dismissHistoryOverlay() {
        isSearchFieldFocused = false
    }
}
