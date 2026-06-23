//
//  HistoryRepositoryProtocol.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

protocol HistoryRepositoryProtocol {
    func fetchRecent(limit: Int) -> [History]
    func upsert(query: String) -> Void
    func isEmpty() -> Bool
}
