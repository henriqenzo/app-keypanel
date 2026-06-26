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

    init(panelManager: PanelManager, settingsRepository: AppSettingsRepositoryProtocol) {
        self.panelManager = panelManager

        statusItem = NSStatusBar.system.statusItem(
            withLength: NSStatusItem.variableLength
        )

        super.init()

        let settings = settingsRepository.fetch()
        let initialIcon = settings?.menuBarIconStyle ?? "star.circle.fill"
        let isVisible = settings?.showMenuBarIcon ?? true

        configureStatusItem(initialIcon: initialIcon)
        statusItem.isVisible = isVisible
        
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

    private func configureStatusItem(initialIcon: String) {

        guard let button = statusItem.button else {
            return
        }

        button.target = self
        button.action = #selector(togglePanel)
        
        // Define o ícone inicial com base no banco de dados
        updateIcon(symbolName: initialIcon)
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
