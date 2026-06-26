//
//  FavoritesView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import SwiftUI
import SwiftData

struct FavoritesView: View {
    
    @State var viewModel: FavoritesViewModel
    
    var body: some View {
        //Group serve para agrupar fluxos condicionais de layout sem quebrar a renderização
        Group{
            if viewModel.isLoading{
                //Tela de carregamento, se o BD estiver ocupado
                ProgressView("Carregando favoritos")
            } else if viewModel.favoriteShortcuts.isEmpty{
                //Se nào tiver nenhum atalho favoritado
                ContentUnavailableView(
                    "Sua lista está vazia.",
                    systemImage: "star",
                    description: Text("Toque no ícone de estrela ao lado de qualquer ação do atalho para guardá-lo aqui.")
                )
            }else{
                //Se houver favoritados, montar a lista
                VStack(spacing: 0){
                    
                    HStack{
                        
                        //Cabeçalho da tela
                        Text("Ação do Atalho")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        Text("Teclas")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                            .frame(width: 80, alignment: .center)
                        
                        Text("Favorito")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                            .frame(width: 60, alignment: .center)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    
                    Divider()
                    
                    //Lista de Favoritos
                    //Passamos o array de atalhos.
                    List(viewModel.favoriteShortcuts) {shortcut in
                        //Para cada repetição, cria uma linha customizada
                        FavoritesRowView(shortcut: shortcut, onToggle: {
                            //Se a linha avisar que mudou o status do favorito, manda viewModel recarregar tudo
                            viewModel.loadFavorites()
                        })
                    }
                    .listStyle(.inset)// Remove as bordas extras e deixa o estilo limpo nativo do macOS
                }
            }
        }//end group
        .onAppear(){
            viewModel.loadFavorites()
        }
    }//end body
}//end View

#Preview {
    PreviewMockContainer.generateMockData()
    
    let mockRepo = FavoriteRepository(modelContext: PreviewMockContainer.context)
    let mockViewModel = FavoritesViewModel(repository: mockRepo)
    
    return FavoritesView(viewModel: mockViewModel)
}
