//
//  MenuBarToggleView.swift
//  Aquiles
//

import SwiftUI

struct MenuBarToggleView: View {
    
    @Binding var showMenuBarIcon: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Permitir ícone na menu bar")
                    .font(.headline)
                    .foregroundStyle(Color.DS.Content.primarySoft)
                
                Text("Exibe um ícone na barra de menus para garantir acesso rápido aos recursos do aplicativo e notificações em tempo real, mesmo com a janela principal fechada.")
                    .font(.subheadline)
                    .foregroundStyle(Color.DS.Content.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
            
            Toggle("", isOn: $showMenuBarIcon)
                .labelsHidden()
                .toggleStyle(.switch)
                .tint(Color.DS.Background.emphasis)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }
}


#Preview {
    struct PreviewWrapper: View {
        @State var isOn = true
        var body: some View {
            MenuBarToggleView(showMenuBarIcon: $isOn)
                .padding()
        }
    }
    return PreviewWrapper()
}
