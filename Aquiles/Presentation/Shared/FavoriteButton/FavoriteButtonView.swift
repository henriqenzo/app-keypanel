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
    
    var body: some View{
       
        Button(action: {
            viewModel.toggleFavorite()
        }){
            Image(systemName: viewModel.isFavorited ? "star.fill" : "star")
                .font(.system(size: 14, weight: .medium))
                //Lógica da cor: amarelo se tiver favoritado, primária caso contrária
                .foregroundColor(viewModel.isFavorited ? .yellow : .primary)
                .padding(6)
                .background(Color.primary.opacity(0.0))
                .cornerRadius(8)
        }
        .buttonStyle(.plain)
        //Hover que aparecer quando coloca o cursor em cima da estrela
        .help(viewModel.isFavorited ? "Remova do seus favoritos" : "Adicione aos seus favoritos")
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
