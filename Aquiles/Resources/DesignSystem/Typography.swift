//
//  Typography.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 02/07/26.
//

import Foundation
import SwiftUI

struct OnboardDesignSystem {
    // Definição das fontes e tamanhos
    static let titleFont: Font = .system(size: 28, weight: .bold, design: .rounded)
    static let descriptionFont: Font = .system(size: 14, weight: .regular, design: .default)
    static let buttonFont: Font = .system(size: 13, weight: .medium)
    
    // Cores e estilos do container central (o quadrado de design)
    static let stepContainerWidth: CGFloat = 400
    static let stepContainerHeight: CGFloat = 280
    static let containerBackground: Color = Color(NSColor.windowBackgroundColor)
    static let containerCornerRadius: CGFloat = 12
    static let containerStrokeColor: Color = Color.gray.opacity(0.2)
}
