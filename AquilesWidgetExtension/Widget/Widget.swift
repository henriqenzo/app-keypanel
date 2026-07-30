//
//  Widget.swift
//  AquilesWidgetExtension
//
//  Created by Enzo Henrique Botelho Romão on 01/07/26.
//

import WidgetKit
import SwiftUI

struct DailyShortcutWidget: Widget {
    let kind: String = "DailyShortcutWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DailyShortcutProvider()) { entry in
            DailyShortcutWidgetView(entry: entry)
        }
        .configurationDisplayName("Atalho Diário")
        .description("Mostra um atalho aleatório recomendado por dia.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
