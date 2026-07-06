//
//  AquilesApp.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

@main
struct AquilesApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Window("App", id: "main-window") {
            AppView()
                .environmentObject(appDelegate.panelManager)
        }
        .windowResizability(.contentSize)
        .windowStyle(.hiddenTitleBar)
        
        Settings {
            EmptyView()
        }
    }
}
