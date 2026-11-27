//
//  DSButtonStyle.swift
//  Aquiles
//
//  Componente "Button" do Figma (05 · Components › Button).
//  Primary = ação principal, Secondary = ação alternativa.
//  Estados: Default · Hover · Pressed · Disabled. Preto no claro, branco no escuro.
//

import SwiftUI

struct DSButtonStyle: ButtonStyle {

    enum Hierarchy {
        case primary
        case secondary
    }

    var hierarchy: Hierarchy = .primary
    var font: Font = .DS.control
    var minWidth: CGFloat = 120

    func makeBody(configuration: Configuration) -> some View {
        DSButton(configuration: configuration, hierarchy: hierarchy, font: font, minWidth: minWidth)
    }

    private struct DSButton: View {
        let configuration: Configuration
        let hierarchy: Hierarchy
        let font: Font
        let minWidth: CGFloat

        @Environment(\.isEnabled) private var isEnabled
        @State private var isHovered = false

        var body: some View {
            configuration.label
                .font(font)
                .foregroundStyle(foreground)
                .padding(.vertical, DS.Spacing.s02)
                .frame(minWidth: minWidth)
                .background(Capsule().fill(background))
                .overlay {
                    if hierarchy == .secondary {
                        Capsule().strokeBorder(Color.DS.Border.strong, lineWidth: DS.BorderWidth.regular)
                    }
                }
                .contentShape(Capsule())
                .opacity(isEnabled ? 1 : DS.Opacity.disabled)
                .onHover { isHovered = $0 }
                .animation(.easeOut(duration: 0.12), value: isHovered)
        }

        private var foreground: Color {
            hierarchy == .primary ? Color.DS.Content.inverse : Color.DS.Content.primary
        }

        private var background: Color {
            switch hierarchy {
            case .primary:
                if configuration.isPressed { return Color.DS.Background.emphasisPressed }
                return isHovered ? Color.DS.Background.emphasisHover : Color.DS.Background.emphasis
            case .secondary:
                if configuration.isPressed { return Color.DS.Fill.overlay }
                return isHovered ? Color.DS.Background.hover : .clear
            }
        }
    }
}

extension ButtonStyle where Self == DSButtonStyle {
    static var dsPrimary: DSButtonStyle { DSButtonStyle(hierarchy: .primary) }
    static var dsSecondary: DSButtonStyle { DSButtonStyle(hierarchy: .secondary) }
}

#Preview {
    VStack(spacing: 12) {
        Button("Continuar") {}.buttonStyle(.dsPrimary)
        Button("Voltar") {}.buttonStyle(.dsSecondary)
        Button("Desabilitado") {}.buttonStyle(.dsPrimary).disabled(true)
    }
    .padding(32)
}
