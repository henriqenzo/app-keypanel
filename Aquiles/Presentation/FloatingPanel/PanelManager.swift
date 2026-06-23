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

    func showPanel() {
        if panel == nil {
            panel = FloatingPanel()
            panel?.contentView = NSHostingView(
                rootView: PanelContentView()
                    .environmentObject(self)
            )
        }
        
        NSApp.keyWindow?.close()

        panel?.positionTopRight()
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
}
