//
//  FavoriteButtonViewModel.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 24/06/26.
//
import Foundation
import Observation

@Observable
final class FavoriteButtonViewModel {
    
    //Dependencia injetada pelo protocolo
    private let repository: FavoriteRepositoryProtocol
    private let shortcutId: UUID
    
    //Estado que a View irá observar
    var isFavorited: Bool = false
    var errorMessage: String? = nil
    
    init(repository: FavoriteRepositoryProtocol, shortcutId: UUID) {
        self.repository = repository
        self.shortcutId = shortcutId
        checkInitialFavoriteStatus()
    }
    
    //Verifica o estado inicial direto no banco ao carregar o componente
    private func checkInitialFavoriteStatus() {
        do {
            self.isFavorited = try repository.isFavorited(shortcutId: shortcutId)
        } catch {
            print("Erro ao checar estado inicial do favorito: \(error)")
            self.isFavorited = false
        }
    }
    
    //Altera o estado do favorito no banco e atualiza a interface
    func toggleFavorite() {
        do {
            try repository.toggleFavorite(shortcutId: shortcutId)
            //Atualiza o estado da UI só se a gravação no BD deu certo
            self.isFavorited.toggle()
            self.errorMessage = nil
        } catch {
            print("Erro ao favoritar/desfavoritar atalho: \(error)")
            self.errorMessage = "Não foi possível salvar o favorito"
        }
    }
}

