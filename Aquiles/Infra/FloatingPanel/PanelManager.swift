//
//  PanelManager.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI
import Combine

final class PanelManager: ObservableObject {

    var panel: FloatingPanel?
    weak var appWindow: NSWindow?

    func showPanel() {
        appWindow?.close()
        
        if panel == nil {
            panel = FloatingPanel()
            panel?.contentView = NSHostingView(
                rootView: PanelContentView()
                    .environmentObject(self)
            )
        }

        panel?.positionTopRight()
        NSApp.activate(ignoringOtherApps: true)
        panel?.makeKeyAndOrderFront(nil)
    }

    func closePanel() {
        panel?.close()
    }

    func togglePanel() {
        if panel?.isVisible == true {
            closePanel()
        } else {
            showPanel()
        }
    }
    
    func showApp() {
        panel?.close()

        appWindow?.makeKeyAndOrderFront(nil)
        appWindow?.orderFrontRegardless()
        NSApp.activate(ignoringOtherApps: true)
    }
}
