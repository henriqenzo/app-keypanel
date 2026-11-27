//
//  KeyView.swift
//  AquilesWidgetExtensionExtension
//
//  Created by Enzo Henrique Botelho Romão on 06/07/26.
//

import SwiftUI
import WidgetKit

struct KeyView: View {

    let keyString: String

    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        ZStack {
            keyCap

            Text(keyString.displayValue)
                .font(.system(size: keyString.fontSize, weight: .medium))
                .foregroundStyle(renderingMode == .fullColor ? AnyShapeStyle(.background) : AnyShapeStyle(.primary))
        }
        .frame(width: 21, height: 21)
    }

    /// No modo colorido a tecla é preenchida e o texto vaza com a cor de fundo.
    /// Nos modos acentuado/transparente (Liquid Glass) o sistema converte tudo em
    /// tons do mesmo tint, então texto "cor de fundo" sobre preenchimento sólido
    /// some. Nesses modos usamos um preenchimento sutil + contorno e texto primário.
    @ViewBuilder
    private var keyCap: some View {
        let shape = RoundedRectangle(cornerRadius: 4, style: .continuous)

        if renderingMode == .fullColor {
            shape.fill(.primary)
        } else {
            shape
                .fill(.primary.opacity(0.15))
                .overlay(shape.strokeBorder(.primary.opacity(0.6), lineWidth: 1))
        }
    }
}
