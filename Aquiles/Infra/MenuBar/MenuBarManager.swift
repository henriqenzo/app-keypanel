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

    // A visibilidade real do ícone depende de DOIS fatores combinados:
    // 1) a preferência do usuário (showMenuBarIcon, configurável em Settings)
    // 2) se o onboarding já foi concluído (não faz sentido mostrar o ícone
    //    do painel flutuante enquanto o usuário ainda está no onboarding)
    private var showMenuBarIconPreference: Bool = true
    private var onBoardingDone: Bool = false

    init(panelManager: PanelManager, settingsRepository: AppSettingsRepositoryProtocol) {
        self.panelManager = panelManager

        statusItem = NSStatusBar.system.statusItem(
            withLength: NSStatusItem.variableLength
        )

        super.init()

        let settings = settingsRepository.fetch()
        let initialIcon = settings?.menuBarIconStyle ?? "star.circle.fill"
        self.showMenuBarIconPreference = settings?.showMenuBarIcon ?? true
        self.onBoardingDone = settings?.onBoardingDone ?? false

        configureStatusItem(initialIcon: initialIcon)
        updateVisibility()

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

        // Disparado pelo OnboardViewModel assim que o usuário conclui o onboarding.
        // É o gatilho que finalmente libera o ícone pra aparecer.
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleOnboardingFinished),
            name: NSNotification.Name("OnboardingFinished"),
            object: nil
        )

        // Disparado pelo botão de debug "Refazer Onboarding" em Settings.
        // Esconde o ícone de novo, já que o app volta pro fluxo de onboarding.
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleOnboardingReset),
            name: NSNotification.Name("OnboardingReset"),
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
            showMenuBarIconPreference = isVisible
            updateVisibility()
        }
    }

    @objc private func handleIconChange(_ notification: Notification) {
        if let iconName = notification.object as? String {
            updateIcon(symbolName: iconName)
        }
    }

    @objc private func handleOnboardingFinished() {
        onBoardingDone = true
        updateVisibility()
    }

    @objc private func handleOnboardingReset() {
        onBoardingDone = false
        updateVisibility()
    }

    /// Única fonte de verdade sobre se o statusItem deve estar visível:
    /// só aparece se o usuário quiser E o onboarding já tiver acabado.
    private func updateVisibility() {
        statusItem.isVisible = showMenuBarIconPreference && onBoardingDone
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
