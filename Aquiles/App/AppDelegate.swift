//
//  AppDelegate.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    
    let panelManager = PanelManager()
    private var menuBarManager: MenuBarManager!

    func applicationDidFinishLaunching(_ notification: Notification) {
        menuBarManager = AppContainer.shared.makeMenuBarManager(panelManager: panelManager)
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(
        _ sender: NSApplication
    ) -> Bool {
        false
    }
}
