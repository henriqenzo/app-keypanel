//
//  SideBarButton.swift
//  Aquiles
//
//  Created by Luciana Liebl de Freitas on 03/07/26.
//

import SwiftUI

struct SideBarButton: View{
    
    let title: String
    let systemImage: String
    let isSelected: Bool
    let action: () -> Void
    
    @State private var isHovered = false
    
    // Figma › Sidebar Button: selecionado = Background/Emphasis + Content/Inverse;
    // padrão = transparente + Content/Primary. Contorno sempre Border/Strong.
    private var background: Color {
        isSelected ? Color.DS.Background.emphasis : .clear
    }

    private var foreground: Color {
        isSelected ? Color.DS.Content.inverse : Color.DS.Content.primary
    }
    
    var body: some View{
        
        Button(action: action){
            
            HStack(spacing: 8){
                
                Image(systemName: systemImage)
                    .font(.system(size: 16))
                    .frame(width: 20)
                
                Text(title)
                    .font(.system(size: 16,
                                  weight: .regular,
                                  design: .serif))
                        
                Spacer()
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .frame(width: 234, height: 44)
            .foregroundStyle(foreground)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(background)
            )
            .overlay{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.DS.Border.strong, lineWidth: DS.BorderWidth.regular)
            }
            .contentShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
        .scaleEffect(isHovered ? 1.02 : 1)
        .animation(.easeOut(duration: 0.15), value: isHovered)
        .onHover{ isHovered = $0}
        
    }//end body
}//end View
