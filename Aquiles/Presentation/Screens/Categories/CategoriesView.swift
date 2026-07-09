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
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 200, maximum: 200), spacing: 32)], alignment: .leading, spacing: 32) {
                    ForEach(viewModel.categories ?? []) { category in
                        NavigationLink(value: category) {
                            CategoryCardView(
                                category: category,
                                imageName: imageName(for: category.name),
                                colorScheme: colorScheme
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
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



private struct CategoryCardView: View{
    
    let category: Category
    let imageName: String
    let colorScheme: ColorScheme
    
    @State private var isHovered = false
    
    var body: some View{
        
        ZStack(alignment: .bottomLeading){
            Rectangle()
                .fill(colorScheme == .dark ? Color.black : Color.white)
            
            VStack(alignment: .leading, spacing: 0){
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 196, height: 73)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Text(category.name)
                    .font(.system(size: 16, weight: .regular, design: .default))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

            }
            .padding(12)
        }
        .frame(width: 220, height: 140)
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(isHovered ? 0.16 : 0.08), radius: isHovered ? 14 : 8, x: 0, y: isHovered ? 8 : 4)
        .scaleEffect(isHovered ? 1.03 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHovered)
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

#Preview {
    CategoriesView()
}
