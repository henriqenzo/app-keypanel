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
            
            // CONTEÚDO PRINCIPAL
            // Mantém .center para as telas de 1 a 4 e usa .top na última tela sem quebrar a harmonia
            HStack(alignment: viewModel.currentStep.isSettingsStep ? .top : .center, spacing: 48) {
                
                // Coluna de texto (título, descrição e controles de configuração)
                VStack(alignment: .leading, spacing: 16) {
                    textGroup
                    
                    if viewModel.currentStep.isSettingsStep {
                        settingsControls
                            .padding(.top, 12)
                            .transition(.opacity)
                    }
                }
                // Fixa rigidamente a largura da coluna para dar estabilidade aos componentes
                .frame(width: 360, alignment: .leading)
                .animation(.easeInOut, value: viewModel.currentStepIndex)
                
                // Quadrado reservado para o design/animação
                ZStack {
                    // Fundo, funciona como placeholder enquanto o vídeo carrega
                    RoundedRectangle(cornerRadius: OnboardDesignSystem.containerCornerRadius)
                        .fill(OnboardDesignSystem.containerBackground)

                    // Vídeo preenche o card inteiro (sem padding), cortado nos cantos arredondados
                    viewModel.currentStep.makeCustomDesignView()
                        .clipShape(RoundedRectangle(cornerRadius: OnboardDesignSystem.containerCornerRadius))
                        // .id força o SwiftUI a destruir e recriar a view a cada troca de step,
                        // o que reinicia o AVQueuePlayer do zero (tanto avançando quanto voltando).
                        .id(viewModel.currentStepIndex)

                }
                .frame(width: OnboardDesignSystem.stepContainerWidth, height: OnboardDesignSystem.stepContainerHeight)
            }
            .padding(.horizontal, 48)
            // Padding perfeito do topo para manter o texto alinhado visualmente com o protótipo
            .padding(.top, 85)
            
            Spacer()
            
            // MARK: - Barra de navegação inferior (Botões Simétricos)
            HStack {
                if viewModel.currentStepIndex > 0 {
                    Button(action: {
                        withAnimation { viewModel.previousStep() }
                    }) {
                        Text("Voltar")
                            .font(OnboardDesignSystem.buttonFont)
                            .foregroundColor(.primary)
                            .padding(.vertical, 8)
                            .frame(minWidth: 120)
                            .background(Color.clear)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(Color.black, lineWidth: 1)
                            )
                            .contentShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
                
                Spacer()
                
                Button(action: {
                    withAnimation { viewModel.nextStep() }
                }) {
                    Text(viewModel.isLastStep ? "Começar a usar" : "Continuar")
                        .font(OnboardDesignSystem.buttonFont)
                        .foregroundColor(.white)
                        .padding(.vertical, 8)
                        .frame(minWidth: 120)
                        .background(Color.black)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 48)
            .padding(.bottom, 32)
        }
        .frame(width: 890, height: 480)
    }
    
    // MARK: - Subviews estruturadas
    
    @ViewBuilder
    private var textGroup: some View {
        Text(viewModel.currentStep.title)
            .font(OnboardDesignSystem.titleFont)
            .multilineTextAlignment(.leading)
            // Impede as reticências e garante que quebre linhas se necessário
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .id("title_\(viewModel.currentStepIndex)")
            .transition(.opacity)
        
        Text(viewModel.currentStep.description)
            .font(OnboardDesignSystem.descriptionFont)
            .foregroundColor(.secondary)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .id("desc_\(viewModel.currentStepIndex)")
            .transition(.opacity)
    }
    
    @ViewBuilder
    private var settingsControls: some View {
        @Bindable var bindings = viewModel.settingsViewModel
        
        // Alinhamento à esquerda forçado com largura total da coluna
        VStack(alignment: .leading, spacing: 12) {
            MenuBarIconPickerView(selectedIcon: $bindings.menuBarIconStyle)
                .frame(maxWidth: .infinity, alignment: .leading)
                .onChange(of: viewModel.settingsViewModel.menuBarIconStyle) { _, _ in
                    viewModel.settingsViewModel.save()
                }
            
            LaunchAtLoginToggleView(launchAtLogin: $bindings.launchAtLogin, compact: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .onChange(of: viewModel.settingsViewModel.launchAtLogin) { _, newValue in
                    viewModel.settingsViewModel.updateLaunchAtLogin(enabled: newValue)
                    viewModel.settingsViewModel.save()
                }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
