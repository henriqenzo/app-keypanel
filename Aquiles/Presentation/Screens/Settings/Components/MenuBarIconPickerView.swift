//
//  MenuBarIconPickerView.swift
//  Aquiles
//

import SwiftUI

struct MenuBarIconPickerView: View {
    
    @Binding var selectedIcon: String

    let availableIcons = [
        "umbrella.fill", 
        "star.circle.fill", 
        "bell.circle.fill", 
        "bolt.circle.fill", 
        "heart.circle.fill"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Escolher ícone da menu bar")
                .foregroundStyle(Color.DS.Content.primarySoft)

            HStack(spacing: 8) {
                ForEach(availableIcons, id: \.self) { iconName in
                    Button(action: {
                        selectedIcon = iconName
                    }) {
                        Image(systemName: iconName)
                            .font(.system(size: 16, weight: .semibold))

                            .foregroundStyle(Color.DS.Content.primary)
                            .frame(width: 32, height: 32)
                            // Figma › Status Bar Icon Option: selecionado = Background/Selected + Border/Strong;
                            // padrão = transparente + Border/Medium
                            .background(selectedIcon == iconName ? Color.DS.Background.selected : Color.clear)
                            .cornerRadius(DS.Radius.l)
                            .overlay(
                                RoundedRectangle(cornerRadius: DS.Radius.l)
                                    .stroke(
                                        selectedIcon == iconName ? Color.DS.Border.strong : Color.DS.Border.medium,
                                        lineWidth: DS.BorderWidth.regular
                                    )
                            )
                            .contentShape(RoundedRectangle(cornerRadius: DS.Radius.l))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

#Preview {

    struct PreviewWrapper: View {
        @State var icon = "umbrella.fill"
        var body: some View {
            MenuBarIconPickerView(selectedIcon: $icon)
                .padding()
        }
    }
    return PreviewWrapper()
}
