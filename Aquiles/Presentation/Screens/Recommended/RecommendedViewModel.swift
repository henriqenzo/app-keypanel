import Foundation
import Observation

@Observable
final class RecommendedViewModel {
    
    private let repository: ShortcutRepositoryProtocol
    
    var recommendedShortcuts: [Shortcut] = []
    
    private let desiredOrder = ["Copiar", "Colar", "Recortar", "Desfazer", "Refazer"]
    
    init(repository: ShortcutRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchRecommendations() {
        do {
            let shortcuts = try repository.fetchSpecificShortcuts(names: desiredOrder)
            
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
