//
//  KeyView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 26/06/26.
//

import SwiftUI

struct KeyView: View {
    
    let keyString: String
    
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: 22, height: 22)
                .foregroundStyle(Color.DS.Key.background)
                .cornerRadius(4)
            
            Text(keyString.displayValue)
                .font(.system(size: keyString.fontSize, weight: .medium))
                .foregroundStyle(Color.DS.Key.label)
        }
    }
}

#Preview("Single Key") {
    VStack {
        KeyView(keyString: "C")
    }
    .frame(width: 200, height: 200)
}
