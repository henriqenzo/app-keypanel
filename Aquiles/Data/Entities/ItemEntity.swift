//
//  ItemEntity.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import SwiftData

@Model
final class ItemEntity {
    var id: UUID
    var timestamp: Date
    
    init(id: UUID = UUID(), timestamp: Date = .now) {
        self.id = id
        self.timestamp = timestamp
    }
    
    // Função auxiliar para converter o dado do banco para o Domain
    func toDomain() -> Item {
        return Item(id: self.id, timestamp: self.timestamp)
    }
}
