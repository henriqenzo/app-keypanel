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
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleIconChange(_:)),
            name: NSNotification.Name("MenuBarIconChanged"),
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleVisibilityChange(_:)),
            name: NSNotification.Name("MenuBarVisibilityChanged"),
            object: nil
        )
    }

    private func configureStatusItem() {

        guard let button = statusItem.button else {
            return
        }

        button.target = self
        button.action = #selector(togglePanel)
        
        // Define o ícone inicial
        updateIcon(symbolName: "umbrella")
    }
    
    @objc private func handleVisibilityChange(_ notification: Notification) {
        if let isVisible = notification.object as? Bool {
            statusItem.isVisible = isVisible
        }
    }
    
    @objc private func handleIconChange(_ notification: Notification) {
        if let iconName = notification.object as? String {
            updateIcon(symbolName: iconName)
        }
    }
    
    func updateIcon(symbolName: String) {
        let image = NSImage(systemSymbolName: symbolName, accessibilityDescription: "Alternar painel flutuante")
        image?.isTemplate = true
        statusItem.button?.image = image
    }

    @objc
    private func togglePanel() {
        panelManager.togglePanel()
    }
}
