//
//  FavoritesViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import Observation
import SwiftData

@Observable
final class FavoritesViewModel {
    
    //Constante para inicializar o repositório
    private var repository: FavoriteRepositoryProtocol
    
    //variáveis de estado que a View irá monitorar
    var favoriteShortcuts: [Shortcut] = [] //lista de atalhos que aparecerá na tela
    var errorMessage: String? = nil
    var isLoading: Bool = false            //controla se o indicador de "carregando" aparece
    
    //Construtor exige que, ao criar a View Model, passe
    init(repository: FavoriteRepositoryProtocol){
        self.repository = repository
        
        DistributedNotificationCenter.default().addObserver(
            self,
            selector: #selector(handleWidgetUpdate),
            name: .didUpdateFavoriteFromWidget,
            object: nil
        )
    }
    
    @objc private func handleWidgetUpdate() {
        DispatchQueue.main.async { [weak self] in
            self?.loadFavorites()
        }
    }
    
    //Função para buscar no BD os favoritados
    func loadFavorites(){
        isLoading = true //mostrar "carregando"
        
        do{
            //Tenta buscar no repositório
            //Como a função no repository tem 'throws', usamos o try
            self.favoriteShortcuts = try repository.fetchFavorites()
            self.errorMessage = nil
        }catch{
            //Se o BD falhar, o catch captura o erro
            self.errorMessage = "Não foi possível carregar seus atalhos favoritos"
            print("Erro no banco de dados FavoritesViewModel: \(error)")
        }
        isLoading = false // Desligar o "carregando"
    }
    
    deinit {
        DistributedNotificationCenter.default().removeObserver(self)
    }
}
