//
//  CategoriesViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

@Observable
class CategoriesViewModel {
    
    var categories: [Category]?
    
    private let repository: CategoryRepositoryProtocol
    
    init(repository: CategoryRepositoryProtocol) {
        self.repository = repository
        fetchAll()
    }
    
    func fetchAll() {
        self.categories = repository.fetchAll()
    }
}
