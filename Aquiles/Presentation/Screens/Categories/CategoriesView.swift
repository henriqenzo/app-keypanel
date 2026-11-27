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
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 200, maximum: 200), spacing: 32)], alignment: .leading, spacing: 32) {
                    ForEach(viewModel.categories ?? []) { category in
                        NavigationLink(value: category) {
                            CategoryCardView(
                                category: category,
                                imageName: imageName(for: category.name)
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
    
    @State private var isHovered = false
    
    var body: some View{
        
        ZStack(alignment: .bottomLeading){
            Rectangle()
                .fill(Color.DS.Background.surface)
            
            VStack(alignment: .leading, spacing: 0){
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 196, height: 73)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .adaptiveLineArt()
                
                Spacer()
                
                Text(category.name)
                    .font(.system(size: 16, weight: .regular, design: .default))
                    .foregroundStyle(Color.DS.Content.primary)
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
                .stroke(Color.DS.Border.subtle, lineWidth: DS.BorderWidth.regular)
        )
        .shadow(color: isHovered ? Color.DS.Effect.cardShadowRaised : Color.DS.Effect.cardShadow, radius: isHovered ? 14 : 8, x: 0, y: isHovered ? 8 : 4)
        .scaleEffect(isHovered ? 1.03 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHovered)
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

// As ilustrações das categorias são PNGs de traço preto sobre fundo BRANCO opaco.
// No claro, `.multiply` faz o branco "sumir" sobre a superfície do card.
// No escuro, inverte (traço branco sobre preto) e `.screen` faz o preto sumir,
// igual ao protótipo escuro do Figma. Quando houver versões das imagens com fundo
// transparente (ou variantes dark no asset catalog), este modificador pode sair.
private struct AdaptiveLineArt: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        if colorScheme == .dark {
            content.colorInvert().blendMode(.screen)
        } else {
            content.blendMode(.multiply)
        }
    }
}

private extension View {
    func adaptiveLineArt() -> some View { modifier(AdaptiveLineArt()) }
}

#Preview {
    CategoriesView()
}
