import SwiftUI
import SwiftData

struct RecommendedView: View {

    @State var viewModel: RecommendedViewModel
    
    var body: some View {
        ScrollView {
            
            
            VStack(spacing: 0) {
                ForEach(viewModel.recommendedShortcuts) { shortcut in
                    
                    FavoritesRowView(shortcut: shortcut, onToggle: {
                        viewModel.fetchRecommendations()
                    })
                    .padding(.horizontal, 20)
                    
                    // Verifica se não é o último item da lista para desenhar o divisor
                    if shortcut.id != viewModel.recommendedShortcuts.last?.id {
                        DSDivider()
                            .padding(.horizontal, 20)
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


