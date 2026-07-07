//
//  FavoriteRepository.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import SwiftData
import WidgetKit


final class FavoriteRepository: FavoriteRepositoryProtocol {
    
    //O modelcontext é o que faz a conexão com o banco em SwiftData
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    // Retorna todos os atalhos que têm favorited == true
    func fetchFavorites() throws -> [Shortcut]{
        
        //Crie um filtro #Predicated  que é aplicado ao SwiftData antes de buscar no BD
        //Esse filtro é aplicado na entidade Shortcut
        let predicate = #Predicate<ShortcutEntity>{ shortcut in
            //só deixa filtrar os objetos do tipo shortcut que tem o atributo favorited true
            shortcut.favorited == true
        }
        
        //O pedido da busca
        //descriptor é um objeto que carrega as instruções da busca
        //FetchDescriptor: faz uma busca no banco de dados
        //<Shortcut>: faz a busca de itens do tipo Shortcut
        //predicate: aplica essa filtro na busca
        var descriptor = FetchDescriptor<ShortcutEntity>(predicate: predicate)
        
        //SortDescriptor: ordene por
        //\. é o KeyPath: uma forma do Swift apontar pra um campo específico do objeto. Lê como: "o campo favoritedAt do Shortcut
        //.reverse: mais recente aparece primeiro
        descriptor.sortBy = [SortDescriptor(\.favoritedAt, order: .reverse)]
    
        //Quem faz a busca em si
        //context: conexão com o BD
        //fetch(descriptor): execute esse pedido
        //try: como o BD pode falhar temos que usar o try
        let entities = try modelContext.fetch(descriptor)
        
        //Mapeia [ShortcutEntity] para [Shortcut] usando sua extensão .toDomain()
        return entities.map { $0.toDomain() }
    }
    
    // Inverte o favorito de um atalho: se era true vira false, e vice-versa
    func toggleFavorite(shortcutId: UUID) throws -> Void{
        //Encontrando o atalho pelo ID
        let predicate = #Predicate<ShortcutEntity>{ shortcut in
            //Filtra no banco o atalho que tem esse ID específico
            shortcut.id == shortcutId
        }
        
        let descriptor = FetchDescriptor<ShortcutEntity>(predicate: predicate)
        let results = try modelContext.fetch(descriptor)
        
        //Pegamos o primeiro resultado, como o id é único só há um
        guard let shortcut = results.first else {
            //se não achar, retorna um erro
            throw RepositoryError.notFound
        }
        
        //Lógica do toggle
        if shortcut.favorited{
            //Era favorito -> remove o favorito
            shortcut.favorited = false
            shortcut.favoritedAt = nil
        }else{
            //Não era favoritado -> adiciona o favorito
            shortcut.favorited = true
            shortcut.favoritedAt = Date()
        }
        
        //Salva as alterações no banco
        try modelContext.save()
        
        WidgetCenter.shared.reloadAllTimelines()
    }
    
    // Retorna true se o atalho for favorito, false se não for
    func isFavorited(shortcutId: UUID) throws -> Bool{
        let predicate = #Predicate<ShortcutEntity>{ shortcut in
            //Filtra no banco o atalho que tem esse ID específico
            shortcut.id == shortcutId
        }
        
        let descriptor = FetchDescriptor<ShortcutEntity>(predicate: predicate)
        
        let results = try modelContext.fetch(descriptor)
        
        return results.first?.favorited ?? false
    }
    
}

enum RepositoryError: Error {
    case notFound
}
