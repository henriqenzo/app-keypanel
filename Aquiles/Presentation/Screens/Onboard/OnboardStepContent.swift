//
//  OnboardStepContent.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 02/07/26.
//

import Foundation
import SwiftUI

enum OnboardStepContent: Int, CaseIterable, Identifiable {
    case welcome = 0
    case menuPanel = 1
    case smartSearch = 2
    case favoritesHistory = 3
    case finalSetup = 4
    
    var id: Int { self.rawValue }
    
    // MARK: - Títulos de cada tela
    // Textos abaixo são um ponto de partida baseado no protótipo.
    // Fique à vontade pra editar livremente aqui, essa é a única fonte de conteúdo do onboarding.
    var title: String {
        switch self {
        case .welcome:          return "O seu Mac,\ndireto ao ponto."
        case .menuPanel:        return "Sempre à mão.\nNunca no caminho."
        case .smartSearch:      return "Busca inteligente."
        case .favoritesHistory: return "Seu fluxo,\nmemorizado."
        case .finalSetup:       return "Ajustes finais."
        }
    }
    
    // MARK: - Descrições de cada tela
    var description: String {
        switch self {
        case .welcome:
            return "Todos os comandos de teclado essenciais do sistema concentrados em um único lugar."
        case .menuPanel:
            return "Um clique no ícone no canto direito abre o painel flutuante. Disponível a qualquer momento."
        case .smartSearch:
            return "Encontre os comandos essenciais do sistema. Digite o que quer fazer ou explore por categorias."
        case .favoritesHistory:
            return "Favorite os comandos mais complexos. Seus últimos 5 atalhos pesquisados ficam salvos automaticamente para consulta rápida."
        case .finalSetup:
            return "Personalize o visual do ícone no canto superior direito e defina se o app deve iniciar junto com o Mac."
        }
    }
    
    /// Só a última etapa expõe os controles reais de configuração
    /// (ícone da menu bar + iniciar com o Mac), reaproveitados da tela de Configurações.
    var isSettingsStep: Bool {
        self == .finalSetup
    }
    
    // MARK: - Área de design central (quadrado)
    /// Espaço reservado para a ilustração/animação de cada etapa, que ainda está sendo
    /// construída separadamente e será componentizada depois.
    ///
    /// Quando o componente de cada etapa estiver pronto, é só trocar o `Color.clear`
    /// por algo como:
    /// ```
    /// switch self {
    /// case .welcome:          WelcomeAnimationView()
    /// case .menuPanel:        MenuPanelAnimationView()
    /// case .smartSearch:      SmartSearchAnimationView()
    /// case .favoritesHistory: FavoritesAnimationView()
    /// case .finalSetup:       FinalSetupAnimationView()
    /// }
    /// ```
    @ViewBuilder
    func makeCustomDesignView() -> some View {
        // TODO: substituir pelo componente de animação/ilustração definitivo desta etapa
        Color.clear
    }
}
