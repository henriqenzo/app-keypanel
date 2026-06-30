import Foundation
import Observation

@Observable
final class RecommendedViewModel {
    // Dependência do repositório de atalhos
    private let repository: ShortcutRepositoryProtocol
    
    var recommendedShortcuts: [Shortcut] = []
    
    // A ordem exata que você quer exibir na tela
    private let desiredOrder = ["Copiar", "Colar", "Recortar", "Desfazer", "Refazer"]
    
    init(repository: ShortcutRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchRecommendations() {
        do {
            // O repositório agora entrega diretamente um array de [Shortcut]
            let shortcuts = try repository.fetchSpecificShortcuts(names: desiredOrder)
            
            // Ordenamos os resultados com base no array 'desiredOrder'
            self.recommendedShortcuts = shortcuts.sorted { (a, b) -> Bool in
                let indexA = desiredOrder.firstIndex(of: a.name) ?? 99
                let indexB = desiredOrder.firstIndex(of: b.name) ?? 99
                return indexA < indexB
            }
            
        } catch {
            print("Erro ao buscar recomendações via ShortcutRepository: \(error)")
        }
    }
}
