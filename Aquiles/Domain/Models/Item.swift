//
//  Item.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

// Uma struct pura, fácil de testar e usar em qualquer lugar
struct Item: Identifiable {
    let id: UUID
    var timestamp: Date
}
