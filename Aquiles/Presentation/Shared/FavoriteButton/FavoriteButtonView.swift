//
//  Untitled.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 24/06/26.
//
import SwiftUI
import SwiftData

struct FavoriteButtonView: View{
    
    var viewModel: FavoriteButtonViewModel
   // @State private var isHovered: Bool = false
    
    var body: some View{
       
        Button(action: {
            viewModel.toggleFavorite()
        }){
            HStack{
                
                Spacer()
                
                Image(systemName: viewModel.isFavorited ? "star.fill" : "star")
                    .font(.system(size: 14, weight: .medium))
                    // Figma › Favorite: estrela cheia e vazia usam Content/Primary
                    .foregroundStyle(Color.DS.Content.primary)
            }
            .padding(6)
            .frame(maxWidth: .infinity)
            .help(viewModel.isFavorited ? "Remover dos favoritos" : "Adicionar aos favoritos")
            
        }
        .buttonStyle(.plain)
        
    }// end body
}// end view

#Preview {
    // Garante que os dados simulados estão inseridos no banco em memória
    _ = PreviewMockContainer.generateMockData()
    
    let repository = FavoriteRepository(modelContext: PreviewMockContainer.context)
    
    // Passamos o ID fixo que geramos no mock para testar o botão
    let targetId = UUID(uuidString: "11111111-1111-1111-1111-111111111111")!
    let viewModel = FavoriteButtonViewModel(repository: repository, shortcutId: targetId)
    
    return FavoriteButtonView(viewModel: viewModel)
        .padding()
}
