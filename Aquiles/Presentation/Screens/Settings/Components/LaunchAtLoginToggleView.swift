//
//  LaunchAtLoginToggleView.swift
//  Aquiles
//

import SwiftUI

struct LaunchAtLoginToggleView: View {
    
    @Binding var launchAtLogin: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Inicialização Junto com o MacBook")
                    .font(.headline)
                
                Text("Permite que o aplicativo inicie automaticamente ao ligar o Mac para que suas ferramentas e o ícone da barra de menus fiquem prontos para uso imediato.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
            
            Toggle("", isOn: $launchAtLogin)
                .labelsHidden()
                .toggleStyle(.switch)
                .tint(.black)
                
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(Color(NSColor.controlBackgroundColor).opacity(0.5))
    }
}
