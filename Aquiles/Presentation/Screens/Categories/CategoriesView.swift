//
//  CategoriesView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct CategoriesView: View {
    
    @Environment(\.colorScheme) var colorScheme
    @State private var viewModel: CategoriesViewModel = AppContainer.shared.makeCategoriesViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 200, maximum: 200), spacing: 24)], alignment: .leading, spacing: 24) {
                    ForEach(viewModel.categories ?? []) { category in
                        NavigationLink(value: category) {
                            
                            ZStack(alignment: .bottomLeading) {
                                Rectangle()
                                    .fill(colorScheme == .dark ? Color.black : Color.white)
                                    
                                
                                VStack(alignment: .leading, spacing: 0) {
                                    Image(imageName(for: category.name))
                                        .renderingMode(.original)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 176, height: 63)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                        .padding(.top, 12)
                                        .foregroundColor(.primary)
                                    
                                    Spacer()
                                    
                                    Text(category.name)
                                        .font(.body)
                                        .foregroundColor(.primary)
                                        .multilineTextAlignment(.leading)
                                        .lineLimit(2)
                                        .padding([.leading, .bottom, .trailing], 16)
                                }
                            }
                            .frame(width: 200, height: 120)
                            .cornerRadius(15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationDestination(for: Category.self) { category in
            ShortcutView(selectedCategory: category)
        }
    }
    
    private func imageName(for categoryName: String) -> String{
        switch categoryName.lowercased(){
        case "acessibilidade":
            return "acessibilidade"
        case "Atalhos Gerais":
            return "atalhosGerais"
        case "atalhos gerais de outros apps nativos":
            return "appsNativos"
        case "capturas de tela":
            return "capturaTela"
        case "edição de texto":
            return "edicaoTexto"
        case "finder e arquivos":
            return "finder"
        case "safari":
            return "safari"
        case "sistema e área de trabalho":
            return "areaTrabalho"
        default:
            return "atalhosGerais"
        }
    }
}

#Preview {
    CategoriesView()
}
