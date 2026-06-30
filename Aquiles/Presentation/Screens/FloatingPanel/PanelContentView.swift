//
//  PanelContentView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct PanelContentView: View {
    @EnvironmentObject var panelManager: PanelManager
    @State var selectedMenu: Int = 0

    
    var body: some View {
        VStack(spacing: 4) {
            HStack {
                SearchView()
                Button {
                    panelManager.showApp()
                } label: {
                    Image(systemName: "house")
                }
            }
            
            Picker(selection: $selectedMenu, label: EmptyView()) {
                Text("Recomendações").tag(0)
                Text("Favoritos").tag(1)
            }
            .pickerStyle(.segmented)
            
            if selectedMenu == 0 {
                RecommendedView(viewModel: AppContainer.shared.makeRecommendedViewModel())
            } else {
               FavoritesView(viewModel: AppContainer.shared.makeFavoritesViewModel())
            }
        }
        .frame(width: 400, height: 300)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
    }
}

#Preview {
    PanelContentView()
}
