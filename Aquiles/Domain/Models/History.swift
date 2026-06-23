//
//  History.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

struct History: Codable {
    var id: UUID
    var query: String
    var searchedAt: String
}

