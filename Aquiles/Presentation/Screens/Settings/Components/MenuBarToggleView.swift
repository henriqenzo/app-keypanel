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
                
                Text("Exibe um ícone na barra de menus para garantir acesso rápido aos recursos do aplicativo e notificações em tempo real, mesmo com a janela principal fechada.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
            
            Toggle("", isOn: $showMenuBarIcon)
                .labelsHidden()
                .toggleStyle(.switch)
                .tint(.accentColor)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(Color(NSColor.controlBackgroundColor).opacity(0.5)) 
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
