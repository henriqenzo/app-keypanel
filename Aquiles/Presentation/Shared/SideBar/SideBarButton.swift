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
    
    @Environment(\.colorScheme) private var colorScheme
    
    private var selectedBackground: Color {
        colorScheme == .dark ? .white : .black
    }

    private var selectedForeground: Color {
        colorScheme == .dark ? .black : .white
    }

    private var normalBackground: Color {
        colorScheme == .dark
            ? Color.black
            : Color.white
    }

    private var normalForeground: Color {
        .primary
    }

    private var borderColor: Color {
        .primary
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
            .foregroundStyle(isSelected ? selectedForeground : normalForeground)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(isSelected ? selectedBackground : normalBackground)
                
            )
            .overlay{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(colorScheme == .dark ? Color.white : Color.black, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .scaleEffect(isHovered ? 1.02 : 1)
        .animation(.easeOut(duration: 0.15), value: isHovered)
        .onHover{ isHovered = $0}
        
    }//end body
}//end View
