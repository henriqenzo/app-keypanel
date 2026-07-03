//
//  SettingsViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import ServiceManagement

@Observable
final class SettingsViewModel {
    
    private var settingsId: UUID?
    var menuBarIconStyle: String = "umbrella.fill"
    var showMenuBarIcon: Bool = true
    var launchAtLogin: Bool = false
    var onBoardingDone: Bool = false
    

    private let repository: AppSettingsRepositoryProtocol
    
    init(repository: AppSettingsRepositoryProtocol) {
        self.repository = repository
        fetch()
    }
        
    func fetch() {
        if let settings = repository.fetch() {

            self.settingsId = settings.id
            self.menuBarIconStyle = settings.menuBarIconStyle
            self.showMenuBarIcon = settings.showMenuBarIcon
            self.onBoardingDone = settings.onBoardingDone
            self.launchAtLogin = SMAppService.mainApp.status == .enabled
        }
    }
    
    func save() {
        let settingsToSave = AppSettings(
            id: self.settingsId ?? UUID(),
            menuBarIconStyle: self.menuBarIconStyle,
            showMenuBarIcon: self.showMenuBarIcon,
            launchAtLogin: self.launchAtLogin,
            onBoardingDone: self.onBoardingDone
        )
        
        repository.save(settingsToSave)
        
        NotificationCenter.default.post(
            name: NSNotification.Name("MenuBarIconChanged"),
            object: self.menuBarIconStyle
        )
        
        NotificationCenter.default.post(
            name: NSNotification.Name("MenuBarVisibilityChanged"),
            object: self.showMenuBarIcon
        )
    }
    
    func updateLaunchAtLogin(enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
                print("App registrado para iniciar com o sistema.")
            } else {
                try SMAppService.mainApp.unregister()
                print("App removido do início do sistema.")
            }
        } catch {
            print("Erro ao tentar alterar o início automático: \(error.localizedDescription)")
            self.launchAtLogin = SMAppService.mainApp.status == .enabled
        }
    }
    
    func markOnBoarding() {

        repository.markOnboardingDone()
        
        self.onBoardingDone = true
    }
    
    /// Apenas para facilitar testes durante o desenvolvimento: volta a flag de onboarding
    /// para `false`, persiste e avisa quem estiver escutando (ex: AppView) pra recarregar
    /// o estado sem precisar fechar/reinstalar o app.
    func resetOnboarding() {
        self.onBoardingDone = false
        save()
        
        NotificationCenter.default.post(
            name: NSNotification.Name("OnboardingReset"),
            object: nil
        )
    }
    
}
