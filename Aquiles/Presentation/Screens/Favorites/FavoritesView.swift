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
    
    let windowOrigin: WindowOrigin
    
    var body: some View {
        Group{
            if viewModel.isLoading{
                ProgressView("Carregando favoritos")
            } else if viewModel.favoriteShortcuts.isEmpty{
                ContentUnavailableView{
                    VStack{
                        Image("semFavoritos")
                            .renderingMode(.template)
                            .foregroundStyle(Color.DS.Content.primary)
                        
                        Text("Sua lista está vazia.")
                            .font(.system(size: 16,
                                           weight: .bold,
                                           design: .serif))
                            .foregroundStyle(Color.DS.Content.primary)
                        
                        Text("Toque no ícone de estrela ao lado de qualquer ação do atalho para guardá-lo aqui.")
                            .font(.body)
                            .foregroundStyle(Color.DS.Content.secondary)
                            .multilineTextAlignment(.center)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }else{
                if windowOrigin == .app {
                    VStack {
                        ShortcutTableView(shortcuts: viewModel.favoriteShortcuts)
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 0) {
                            ForEach(viewModel.favoriteShortcuts) { shortcut in
                                ShortcutRowView(shortcut: shortcut)
                                .padding(.horizontal, 20)
                                
                                if shortcut.id != viewModel.favoriteShortcuts.last?.id {
                                    DSDivider()
                                        .padding(.horizontal, 20)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .onAppear(){
            viewModel.loadFavorites()
        }
    }
}

#Preview {
    _ = PreviewMockContainer.generateMockData()
    
    let mockRepo = FavoriteRepository(modelContext: PreviewMockContainer.context)
    let mockViewModel = FavoritesViewModel(repository: mockRepo)
    
    return FavoritesView(viewModel: mockViewModel, windowOrigin: .app)
}
