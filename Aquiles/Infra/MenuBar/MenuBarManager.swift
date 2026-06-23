//
//  MenuBarManager.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import AppKit

final class MenuBarManager: NSObject {

    private let panelManager: PanelManager
    private let statusItem: NSStatusItem

    init(panelManager: PanelManager) {
        self.panelManager = panelManager

        statusItem = NSStatusBar.system.statusItem(
            withLength: NSStatusItem.variableLength
        )

        super.init()

        configureStatusItem()
    }

    private func configureStatusItem() {

        guard let button = statusItem.button else {
            return
        }

        let image = NSImage(systemSymbolName: "umbrella", accessibilityDescription: "Alternar painel flutuante")
        image?.isTemplate = true

        button.image = image
        button.target = self
        button.action = #selector(togglePanel)
    }

    @objc
    private func togglePanel() {
        panelManager.togglePanel()
    }
}
