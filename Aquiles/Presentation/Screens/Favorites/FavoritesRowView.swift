//
//  FavoritesRowView.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 25/06/26.
//
import SwiftUI
import SwiftData

struct FavoritesRowView: View{
    
    //Propriedades que a linha precisa receber para existir
    let shortcut: Shortcut //atalho específico da linha
    var onToggle: () -> Void //função que será avisada quando o botao for clicado
    
    //Captura o contexto do Swiftdata
    @Environment(\.modelContext) private var modelContext
    
    var body: some View{
        HStack{
            
            //Coluna 1: Nome e Descrição do atalho
            VStack(alignment: .leading, spacing: 4){
                Text(shortcut.name)
                    .font(.body)
                    .fontWeight(.medium)
                
                if let description = shortcut.shortcutDescription{
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            //Coluna 2: combinação de teclas
            HStack(spacing: 4){
                Text(shortcut.keyCombination)
                    .font(.system(size: 11, weight: .bold, design: .monospaced)) // Fonte estilo código
                    .padding(.horizontal, 6)
                    .padding(.vertical, 4)
                    .background(Color.primary.opacity(0.1)) // Fundo cinza bem claro adaptável (Dark/Light mode)
                    .cornerRadius(4)
            }
            .frame(width: 80, alignment: .center)
            
            //Coluna 3: botao estrela
            FavoriteButtonView(
                viewModel: FavoriteButtonViewModel(
                    repository: FavoriteRepository(modelContext: modelContext),
                    shortcutId: shortcut.id
                )
            )
            .frame(width: 60, alignment: .center)
            .simultaneousGesture(TapGesture().onEnded{
                //coloca uma fração de segundos de segundos de espera
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2){
                    onToggle() //Executa a ação de recarregar a lista na tela principal
                }
            })
        }
        .padding(.vertical, 6) //espaçamento interno superior e inferior da linha
    }//end body
    
}//end View
