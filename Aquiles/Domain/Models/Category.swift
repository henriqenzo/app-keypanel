//
//  Category.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

struct Category: Identifiable, Decodable, Hashable {
    let id: UUID
    let name: String
}
