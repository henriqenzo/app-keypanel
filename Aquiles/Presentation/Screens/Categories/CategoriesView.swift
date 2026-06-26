//
//  CategoriesView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct CategoriesView: View {
    
    @State private var viewModel: CategoriesViewModel = AppContainer.shared.makeCategoriesViewModel()
    
    var body: some View {
        Text("Categories")
        
        List(viewModel.categories ?? []) { category in
            Text(category.name)
                .font(.title3)
        }
    }
}

#Preview {
    CategoriesView()
}
