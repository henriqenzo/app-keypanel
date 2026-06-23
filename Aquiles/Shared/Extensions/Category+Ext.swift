//
//  CategoryEntity+Ext.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

extension CategoryEntity {
    func toDomain() -> Category {
        return Category(
            id: self.id,
            name: self.name,
        )
    }
}

extension Category {
    func toEntity() -> CategoryEntity {
        return CategoryEntity(
            id: self.id,
            name: self.name,
        )
    }
}


