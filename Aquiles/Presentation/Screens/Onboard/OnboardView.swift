//
//  OnboardView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct OnboardView: View {
    
    @State var viewModel: OnboardViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Conteúdo principal: texto à esquerda + área reservada de design à direita
            HStack(alignment: .top, spacing: 48) {
                
                // Coluna de texto (título, descrição e, na última etapa, os controles reais)
                VStack(alignment: .leading, spacing: 16) {
                    Text(viewModel.currentStep.title)
                        .font(OnboardDesignSystem.titleFont)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .id("title_\(viewModel.currentStepIndex)")
                        .transition(.opacity)
                    
                    Text(viewModel.currentStep.description)
                        .font(OnboardDesignSystem.descriptionFont)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .id("desc_\(viewModel.currentStepIndex)")
                        .transition(.opacity)
                    
                    // Apenas a última etapa mostra os controles de configuração,
                    // reaproveitando os mesmos componentes da SettingsView.
                    if viewModel.currentStep.isSettingsStep {
                        settingsControls
                            .padding(.top, 4)
                            .transition(.opacity)
                    }
                }
                .frame(width: 320, alignment: .leading)
                .animation(.easeInOut, value: viewModel.currentStepIndex)
                
                // Quadrado reservado para o design/animação de cada etapa (ainda em construção)
                RoundedRectangle(cornerRadius: OnboardDesignSystem.containerCornerRadius)
                    .fill(OnboardDesignSystem.containerBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: OnboardDesignSystem.containerCornerRadius)
                            .stroke(OnboardDesignSystem.containerStrokeColor, lineWidth: 1)
                    )
                    .frame(width: OnboardDesignSystem.stepContainerWidth, height: OnboardDesignSystem.stepContainerHeight)
                    .overlay(
                        viewModel.currentStep.makeCustomDesignView()
                            .padding(20)
                    )
            }
            .padding(.horizontal, 48)
            .padding(.top, 56)
            
            Spacer()
            
            // Barra de navegação inferior
            HStack {
                if viewModel.currentStepIndex > 0 {
                    Button("Voltar") {
                        withAnimation { viewModel.previousStep() }
                    }
                    .font(OnboardDesignSystem.buttonFont)
                    .buttonStyle(.bordered)
                    .clipShape(Capsule())
                    .controlSize(.large)
                }
                
                Spacer()
                
                Button(viewModel.isLastStep ? "Começar a usar" : "Continuar") {
                    withAnimation { viewModel.nextStep() }
                }
                .font(OnboardDesignSystem.buttonFont)
                .buttonStyle(.borderedProminent)
                .clipShape(Capsule())
                .controlSize(.large)
            }
            .padding(.horizontal, 48)
            .padding(.bottom, 32)
        }
        .frame(width: 890, height: 480)
    }
    
    // MARK: - Controles reaproveitados da tela de Configurações
    /// Usa os mesmos componentes da `SettingsView` (ícone da menu bar e iniciar com o Mac),
    /// já ligados ao `SettingsViewModel` compartilhado, então o que for definido aqui
    /// já é a configuração real do app — sem duplicar lógica.
    @ViewBuilder
    private var settingsControls: some View {
        @Bindable var bindings = viewModel.settingsViewModel
        
        VStack(alignment: .leading, spacing: 16) {
            MenuBarIconPickerView(selectedIcon: $bindings.menuBarIconStyle)
                .onChange(of: viewModel.settingsViewModel.menuBarIconStyle) { _, _ in
                    viewModel.settingsViewModel.save()
                }
            
            LaunchAtLoginToggleView(launchAtLogin: $bindings.launchAtLogin)
                .onChange(of: viewModel.settingsViewModel.launchAtLogin) { _, newValue in
                    viewModel.settingsViewModel.updateLaunchAtLogin(enabled: newValue)
                    viewModel.settingsViewModel.save()
                }
        }
    }
}


