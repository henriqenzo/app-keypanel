//
//  ShortcutRowView.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 25/06/26.
//
import SwiftUI
import SwiftData

struct ShortcutRowView: View{
    
    let shortcut: Shortcut
    
    var body: some View{
        HStack{
            
            //Coluna 1: Nome e Descrição do atalho
            VStack(alignment: .leading, spacing: 4){
                Text(shortcut.name)
                    .font(.body)
                    .fontWeight(.medium)
            }
            
            Spacer()
            
            //Coluna 2: combinação de teclas
            KeyCombinationView(keys: shortcut.keyCombination.parseKeyCombination())
                .padding(.trailing, 8)

            //Coluna 3: botao estrela
            FavoriteButtonView(
                viewModel: AppContainer.shared.makeFavoriteButtonViewModel(shortcutId: shortcut.id)
            )
            .frame(width: 60, alignment: .center)
        }
        .padding(.vertical, 6)
    }
    
}
