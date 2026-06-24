//
//  PanelContentView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct PanelContentView: View {
    @EnvironmentObject var panelManager: PanelManager
    
    var body: some View {
        VStack {
            Text("Painel Flutuante")
            
            Button {
                panelManager.showApp()
            } label: {
                Image(systemName: "house")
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
