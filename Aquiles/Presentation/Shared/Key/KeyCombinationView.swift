//
//  KeyCombinationView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 26/06/26.
//

import SwiftUI

struct KeyCombinationView: View {
    
    let keys: [String]
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<keys.count, id: \.self) { index in
                KeyView(keyString: keys[index])
                
                if index < keys.count - 1 {
                    Text("+")
                        .font(.title3)
                        .foregroundStyle(Color.DS.Content.primary)
                }
            }
        }
    }
}

#Preview {
    let string = "⇧ + ⌘ + Z"
    
    KeyCombinationView(
        keys: string.parseKeyCombination()
    )
}
