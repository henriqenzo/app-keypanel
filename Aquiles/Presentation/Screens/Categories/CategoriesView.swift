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
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 180, maximum: 180), spacing: 24)], alignment: .leading, spacing: 24) {
                    ForEach(viewModel.categories ?? []) { category in
                        NavigationLink(destination: ShortcutView(selectedCategory: category)) {
                            
                            ZStack(alignment: .bottomLeading) {
                                Rectangle()
                                    .fill(Color.black)
                                    .cornerRadius(15)
                                
                                Text(category.name)
                                    .font(.title3)
                                    .foregroundColor(.white)
                                    .padding(16)
                            }
                            .frame(width: 180, height: 120)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}

#Preview {
    CategoriesView()
}
