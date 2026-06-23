//
//  SettingsViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

@Observable
final class SettingsViewModel {
    
    private var settingsId: UUID?
    var menuBarIconStyle: String = "star.circle.fill"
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
            self.launchAtLogin = settings.launchAtLogin
            self.onBoardingDone = settings.onBoardingDone
        }
    }
    
    func save() {
        let settingsToSave = AppSettings(
            id: self.settingsId ?? UUID(),
            menuBarIconStyle: self.menuBarIconStyle,
            launchAtLogin: self.launchAtLogin,
            onBoardingDone: self.onBoardingDone
        )
        
        repository.save(settingsToSave)
    }
    
    func markOnBoarding() {

        repository.markOnboardingDone()
        
        self.onBoardingDone = true
    }
    
}
