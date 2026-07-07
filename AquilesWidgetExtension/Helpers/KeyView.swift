//
//  KeyView.swift
//  AquilesWidgetExtensionExtension
//
//  Created by Enzo Henrique Botelho Romão on 06/07/26.
//

import SwiftUI

struct KeyView: View {
    
    let keyString: String
    
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: 21, height: 21)
                .foregroundStyle(.primary)
                .cornerRadius(4)
            
            Text(keyString.displayValue)
                .font(.system(size: keyString.fontSize, weight: .medium))
                .foregroundStyle(.background)
        }
    }
}

