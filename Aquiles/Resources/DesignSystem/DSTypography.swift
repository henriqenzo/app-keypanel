//
//  DSTypography.swift
//  Aquiles
//
//  Estilos de texto do Keypanel Design System (Figma › Design System › 03 · Typography).
//
//  Famílias do Figma:
//    • DM Serif Text → títulos
//    • Albert Sans   → todo o resto
//    • SF Pro        → só SF Symbols
//
//  As fontes DM Serif Text e Albert Sans ainda NÃO estão embarcadas no app. Enquanto não
//  forem adicionadas (arquivos .ttf no bundle + `ATSApplicationFontsPath` no Info.plist),
//  os tokens caem automaticamente na fonte do sistema (serif para títulos), então já dá
//  pra usar os tokens nas views sem quebrar nada.
//  Line height do Figma não é aplicado aqui: em SwiftUI ele é ajustado com `.lineSpacing`.
//

import SwiftUI
import AppKit

extension Font {
    enum DS {

        // MARK: Title (DM Serif Text)
        /// Títulos das telas de onboarding · 26
        static let titleLarge = title(26)
        /// Título da área de conteúdo (Biblioteca, categoria) · 16
        static let titleMedium = title(16)
        /// Títulos de empty state · 14
        static let titleSmall = title(14)
        /// Abas do painel flutuante · 12
        static let titleMini = title(12)

        // MARK: Body (Albert Sans)
        /// Ação do atalho, listas · Medium 12
        static let bodyDefault = body(12, .medium)
        /// Descrições de empty state · Regular 12
        static let bodyDescription = body(12, .regular)
        /// Frases enfatizadas · Bold 12
        static let bodyEmphasis = body(12, .bold)
        /// Texto de apoio do onboarding · Light 16
        static let bodyOnboarding = body(16, .light)
        /// Labels de configuração do onboarding · SemiBold 16
        static let bodyOnboardingStrong = body(16, .semibold)
        /// Títulos de seção e de configuração · Medium 14
        static let bodySection = body(14, .medium)

        // MARK: Card, Control, Label, Navigation, Table
        static let cardTitle = body(20, .regular)
        static let cardTitleEmphasis = body(20, .medium)
        /// Texto de botões e do campo de busca · Medium 14
        static let control = body(14, .medium)
        static let label10 = body(10, .medium)
        /// Detalhes e contadores · Medium 11
        static let labelDetail = body(11, .medium)
        /// Itens da sidebar · SemiBold 13
        static let sidebarItem = body(13, .semibold)
        /// Cabeçalho de coluna · Bold 12
        static let tableHeader = body(12, .bold)
        /// Texto dentro da tecla (CMD, C…) · Medium 7
        static let keyLabel = body(7, .medium)
        static let widgetTitle = body(20, .bold)

        // MARK: Icon (SF Pro, para SF Symbols)
        static let iconKey = Font.system(size: 7, weight: .medium)
        static let iconMini = Font.system(size: 10, weight: .medium)
        static let iconSmall = Font.system(size: 11, weight: .medium)
        static let icon12 = Font.system(size: 12, weight: .medium)
        static let iconMedium = Font.system(size: 13, weight: .medium)
        static let iconSearch = Font.system(size: 13, weight: .medium)
        static let iconStatusBar = Font.system(size: 11, weight: .semibold)

        // MARK: - Famílias

        private static let titleFamily = "DM Serif Text"
        private static let bodyFamily = "Albert Sans"

        static func title(_ size: CGFloat) -> Font {
            isInstalled(titleFamily)
                ? .custom(titleFamily, fixedSize: size)
                : .system(size: size, weight: .regular, design: .serif)
        }

        static func body(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
            isInstalled(bodyFamily)
                ? .custom(bodyFamily, fixedSize: size).weight(weight)
                : .system(size: size, weight: weight)
        }

        private static func isInstalled(_ family: String) -> Bool {
            NSFontManager.shared.availableFontFamilies.contains(family)
        }
    }
}
