//
//  DSDivider.swift
//  Aquiles
//
//  Divisor de lista com a cor `Separator/Default` do Figma
//  (o `Divider()` nativo usa a cor do sistema, que não bate com o protótipo).
//

import SwiftUI

struct DSDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color.DS.Separator.default)
            .frame(height: DS.BorderWidth.regular)
            .frame(maxWidth: .infinity)
    }
}
