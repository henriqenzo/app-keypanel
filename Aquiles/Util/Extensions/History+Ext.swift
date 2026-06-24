//
//  History+Ext.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 23/06/26.
//

import Foundation

extension HistoryEntity {
    func toDomain() -> History {
        return History(
            id: self.id,
            query: self.query,
            searchedAt: self.searchedAt
        )
    }
}

extension History{
    func toEntity() -> HistoryEntity {
        return HistoryEntity(
            id: self.id,
            query: self.query,
            searchedAt: self.searchedAt
        )
    }
}


