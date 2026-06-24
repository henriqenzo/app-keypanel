//
//  HistoryEntity.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import SwiftData

@Model
final class HistoryEntity: Identifiable {
    @Attribute(.unique) var id: UUID
    var query: String
    var searchedAt: String
    
    init(
        id: UUID = UUID(),
        query: String,
        searchedAt: String
    ) {
        self.id = id
        self.query = query
        self.searchedAt = searchedAt
    }
    
}


