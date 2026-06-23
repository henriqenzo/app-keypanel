//
//  HistoryRepository.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import SwiftData

//aqui que ela assina o contrato do protocolo, ou seja, é obrigada a implementar todos os métodos dele.
final class HistoryRepository: HistoryRepositoryProtocol {
 
    //aqui guarda o contexto do swiftdata como se fosse a conexao com o banco.
    //nele podemos fazer consultas,inserir dados, atualizar...
    private let modelContext: ModelContext
 
    //aqui quem criar o repositório passa o contexto por fora, em vez de o repositório criar o próprio contexto.
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
 
    // Retorna as `limit` pesquisas mais recentes, ordenadas por searched_at (mais nova primeiro)
    func fetchRecent(limit: Int) -> [History] {
        //o FetchDescriptor é tipo o select do sql, o historyEntity fala qual tabela buscar
        //é como no SQL SELECT * FROM history ORDER BY searched_at DESC
        var descriptor = FetchDescriptor<HistoryEntity>(
            sortBy: [SortDescriptor(\.searched_at, order: .reverse)]
        )
        descriptor.fetchLimit = limit //aqui limita quantos registros serão retornados
 
        let entities = (try? modelContext.fetch(descriptor)) ?? []//aqui executa a consulta se vier erro, trata ele e retorna nill [].
        return entities.map { $0.toDomain() } //map percorre cada entidade e a transforma
    }
    
    // Insere nova entrada ou atualiza searched_at se a query já existe (Atualiza se existir, cria se não existir.)
       func upsert(query: String) {
           let normalizedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines) //Remove espaços extras.
    
           //#Predicate é uma macro do Swift que cria um filtro type-safe — equivale ao WHERE query = '...' no SQL
           let predicate = #Predicate<HistoryEntity> { $0.query == normalizedQuery } //$0 Representa cada registro.
           //Monta a consulta com o filtro acima.
           var descriptor = FetchDescriptor<HistoryEntity>(predicate: predicate)
           // O limite é so 1 porque só precisamos saber se existe ao menos um registro com essa query — não há razão para buscar mais.
           descriptor.fetchLimit = 1
    
           //Date() é o instante atual. ISO8601DateFormatter converte para uma string no formato padrão internacional (2026-06-23T14:30:00Z
           let now = ISO8601DateFormatter().string(from: Date())
    
           //Tenta buscar o primeiro registro com aquela query. Se encontrar (if let faz o unwrap do optional), apenas atualiza o searched_at
           if let existing = try? modelContext.fetch(descriptor).first {
               existing.searched_at = now
           } else {//Se não encontrar, cria uma nova entidade e a registra no contexto com insert. O registro ainda não foi salvo em disco — só foi adicionado ao contexto em memória.
               let newEntry = HistoryEntity(query: normalizedQuery, searched_at: now)
               modelContext.insert(newEntry)
           }
           //Persiste tudo em disco.
           try? modelContext.save()
       }
    
       // Retorna true se não houver nenhum registro no histórico
       func isEmpty() -> Bool {
           let descriptor = FetchDescriptor<HistoryEntity>()
           let count = (try? modelContext.fetchCount(descriptor)) ?? 0
           return count == 0
       }
 
}
//resumo:
//fetchRecent()
//↓
//Busca os últimos registros

//upsert()
//↓
//Se existe → atualiza
//Se não existe → cria

//isEmpty()
//↓
//Verifica se há registros
