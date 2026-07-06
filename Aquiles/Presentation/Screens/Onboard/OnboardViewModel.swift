//
//  OnboardViewModel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import SwiftUI

@Observable
class OnboardViewModel {
    
    // Pega automaticamente todos os passos definidos no Enum
    let steps = OnboardStepContent.allCases
    var currentStepIndex: Int = 0
    
    var settingsViewModel: SettingsViewModel
    
    init(settingsViewModel: SettingsViewModel) {
        self.settingsViewModel = settingsViewModel
    }
    
    // Retorna o caso atual do Enum de conteúdo
    var currentStep: OnboardStepContent {
        steps[currentStepIndex]
    }
    
    var isLastStep: Bool {
        currentStepIndex == steps.count - 1
    }
    
    func nextStep() {
        if isLastStep {
            finishOnboarding()
        } else {
            currentStepIndex += 1
        }
    }
    
    func previousStep() {
        if currentStepIndex > 0 {
            currentStepIndex -= 1
        }
    }
    
    private func finishOnboarding() {
        settingsViewModel.save()
        settingsViewModel.markOnBoarding()
        
        // Avisa o MenuBarManager que o onboarding acabou, liberando o ícone
        // do painel flutuante pra aparecer na menu bar (respeitando ainda a
        // preferência showMenuBarIcon do usuário).
        NotificationCenter.default.post(
            name: NSNotification.Name("OnboardingFinished"),
            object: nil
        )
        
        print("Onboarding finalizado com sucesso!")
    }
}
