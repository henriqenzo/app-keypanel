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

            HStack(spacing: 8) {
                ForEach(availableIcons, id: \.self) { iconName in
                    Button(action: {
                        selectedIcon = iconName
                    }) {
                        Image(systemName: iconName)
                            .font(.system(size: 16, weight: .semibold))

                            .foregroundColor(selectedIcon == iconName ? Color(NSColor.windowBackgroundColor) : .primary)
                            .frame(width: 32, height: 32)

                            .background(selectedIcon == iconName ? Color.primary : Color.clear)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.primary, lineWidth: selectedIcon == iconName ? 0 : 1.5)
                            )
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
