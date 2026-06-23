//
//  AquilesApp.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

@main
struct AquilesApp: App {
    let panelManager = PanelManager()
    
    var body: some Scene {
        WindowGroup {
            Text("Hello world!")
                .onAppear {
                    panelManager.showPanel()
                }
        }
    }
}


