//
//  DSColor.swift
//  Aquiles
//
//  Tokens semânticos de cor do Keypanel Design System (Figma › Design System › 02 · Color).
//
//  Cada token é um colorset em `Assets.xcassets/DesignSystem/<Grupo>/<Token>` com 4 variações:
//  Light, Dark, Light High Contrast e Dark High Contrast. O macOS escolhe a variação sozinho
//  conforme a aparência do sistema, então NUNCA use `colorScheme == .dark ? … : …` nem
//  `Color.black` / `Color.white` direto nas views: use um token daqui.
//
//  Para alterar um valor, edite o colorset no Assets.xcassets (as 4 aparências ficam lá).
//  Os nomes espelham o Figma: `Background/Emphasis` → `Color.DS.Background.emphasis`.
//

import SwiftUI

extension Color {
    enum DS {

        enum Background {
            /// Fundo base da janela do app.
            static let window = Color(.Background.window)
            /// Cards, campos e superfícies elevadas.
            static let surface = Color(.Background.surface)
            /// Fundo do campo de busca (painel flutuante).
            static let field = Color(.Background.field)
            /// Camada de destaque do campo de busca.
            static let fieldHighlight = Color(.Background.fieldHighlight)
            /// Linhas alternadas de tabela.
            static let rowAlternate = Color(.Background.rowAlternate)
            /// Item neutro selecionado.
            static let selected = Color(.Background.selected)
            /// Hover em itens neutros (linhas, estrela de favorito).
            static let hover = Color(.Background.hover)
            /// Pílula selecionada e botão primário (preto no claro, branco no escuro).
            static let emphasis = Color(.Background.emphasis)
            static let emphasisHover = Color(.Background.emphasisHover)
            static let emphasisPressed = Color(.Background.emphasisPressed)
        }

        enum Fill {
            /// Vidro do painel flutuante.
            static let subtle = Color(.Fill.subtle)
            /// Overlays e controles secundários pressionados.
            static let overlay = Color(.Fill.overlay)
        }

        enum Material {
            /// Fundo do painel flutuante (popover).
            static let popover = Color(.Material.popover)
            static let sidebar = Color(.Material.sidebar)
            static let sidebarGlass = Color(.Material.sidebarGlass)
        }

        enum Separator {
            static let system = Color(.Separator.system)
            /// Divisores de lista.
            static let `default` = Color(.Separator.default)
        }

        enum Border {
            /// Contorno de botões e campos.
            static let strong = Color(.Border.strong)
            /// Contorno de controles secundários.
            static let medium = Color(.Border.medium)
            /// Contorno decorativo.
            static let soft = Color(.Border.soft)
            /// Contorno fininho de superfícies.
            static let subtle = Color(.Border.subtle)
        }

        enum Content {
            /// Texto e ícones principais.
            static let primary = Color(.Content.primary)
            /// Labels (equivalente ao labelColor do macOS).
            static let primarySoft = Color(.Content.primarySoft)
            /// Descrições e textos de apoio.
            static let secondary = Color(.Content.secondary)
            /// Camada vibrante / desabilitado.
            static let tertiary = Color(.Content.tertiary)
            /// Texto sobre `Background.emphasis`.
            static let inverse = Color(.Content.inverse)
        }

        enum Icon {
            static let primary = Color(.Icon.primary)
        }

        enum Key {
            /// Fundo da tecla (keycap).
            static let background = Color(.Key.background)
            /// Texto dentro da tecla.
            static let label = Color(.Key.label)
        }

        enum Effect {
            static let shadowSoft = Color(.Effect.shadowSoft)
            static let shadowMedium = Color(.Effect.shadowMedium)
            static let shadowStrong = Color(.Effect.shadowStrong)
            static let keyBevel = Color(.Effect.keyBevel)
            static let keyEdge = Color(.Effect.keyEdge)
            /// Sombra do card de categoria.
            static let cardShadow = Color(.Effect.cardShadow)
            /// Sombra do card de categoria em hover/selecionado.
            static let cardShadowRaised = Color(.Effect.cardShadowRaised)
        }
    }
}
