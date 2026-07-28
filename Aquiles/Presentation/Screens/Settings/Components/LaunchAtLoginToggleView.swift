//
//  LaunchAtLoginToggleView.swift
//  Aquiles
//

import SwiftUI

struct LaunchAtLoginToggleView: View {
    
    @Binding var launchAtLogin: Bool
    
    /// Quando `true`, esconde a descrição. Usado no Onboarding, que só quer o título + o toggle alinhados com os ícones acima.
    /// Padrão `false` mantém o visual atual usado na tela de Configurações.
    var compact: Bool = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Inicialização Junto com o MacBook:")
                    .font(.headline)
                
                if !compact {
                    Text("Permite que o aplicativo inicie automaticamente ao ligar o Mac para que suas ferramentas e o ícone da barra de menus fiquem prontos para uso imediato.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            
            Spacer()
            
            Toggle("", isOn: $launchAtLogin)
                .labelsHidden()
                .toggleStyle(.switch)
                .tint(Color("ToggleTint"))
                
        }
        .padding(.horizontal, compact ? 0 : 16)
        .padding(.vertical, compact ? 0 : 16)
        .background(compact ? Color.clear : Color(NSColor.controlBackgroundColor).opacity(0.5))
    }
}
