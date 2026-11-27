//
//  OnboardDesignSystem.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 02/07/26.
//

import Foundation
import SwiftUI

struct OnboardDesignSystem {
    // MARK: - Fontes e Tipografia (Atualizadas para o novo estilo)
    // Usando .system sem .rounded e com pesos mais leves para o visual minimalista.
    static let titleFont: Font = .system(size: 28, weight: .bold, design: .serif)
    static let descriptionFont: Font = .system(size: 14, weight: .regular, design: .default)
    static let buttonFont: Font = .system(size: 13, weight: .regular) // Fonte do botão mais leve
    
    // MARK: - Cores e Estilos do Container Central
    static let stepContainerWidth: CGFloat = 400
    static let stepContainerHeight: CGFloat = 280
    static let containerBackground: Color = Color.DS.Background.surface
    static let containerCornerRadius: CGFloat = DS.Radius.xl2
    static let containerStrokeColor: Color = Color.DS.Border.subtle
}
