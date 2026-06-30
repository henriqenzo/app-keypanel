import SwiftUI
import SwiftData

struct RecommendedView: View {
    // Injetamos ou mantemos o estado da ViewModel
    @State var viewModel: RecommendedViewModel
    
    var body: some View {
        ScrollView {
            
            
            VStack(spacing: 0) {
                ForEach(viewModel.recommendedShortcuts) { shortcut in
                    
                    // Note: Ajustei para FavoriteRowView para coincidir com o componente sem o "s" extra
                    FavoritesRowView(shortcut: shortcut, onToggle: {
                        // Quando houver uma alteração de estado no botão, recarregamos do banco
                        viewModel.fetchRecommendations()
                    })
                    .padding(.horizontal, 16)
                    
                    // Verifica se não é o último item da lista para desenhar o divisor
                    if shortcut.id != viewModel.recommendedShortcuts.last?.id {
                        Divider()
                            .padding(.horizontal, 16)
                    }
                }
            }
        }
        .padding(.vertical, 8)
        // Dispara a busca síncrona no banco de dados assim que o painel exibe a aba
        .onAppear {
            viewModel.fetchRecommendations()
        }
    }
}


