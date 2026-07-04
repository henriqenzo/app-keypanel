//
//  Provider.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 03/07/26.
//

import WidgetKit

struct SimpleEntry: TimelineEntry {
    let date: Date
    let shortcut: Shortcut?
}

@MainActor
struct DailyShortcutProvider: TimelineProvider {
    typealias Entry = SimpleEntry

    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), shortcut: nil)
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> Void) {
        let shortcuts = (try? WidgetContainer.shared.makeShortcutRepository().fetchAll()) ?? []
        let entry = SimpleEntry(date: Date(), shortcut: shortcuts.first)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> Void) {
        let shortcuts = (try? WidgetContainer.shared.makeShortcutRepository().fetchAll()) ?? []
        
        guard !shortcuts.isEmpty else {
            // Se não houver atalhos, tenta atualizar novamente em 1 hora
            let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: Date())!
            let timeline = Timeline(entries: [SimpleEntry(date: Date(), shortcut: nil)], policy: .after(nextUpdate))
            completion(timeline)
            return
        }
        
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        // Semente baseada no dia de hoje
        let seed = Int(today.timeIntervalSince1970)
        var generator = LinearCongruentialGenerator(seed: UInt64(seed))
        let randomShortcut = shortcuts.randomElement(using: &generator)
        
        // Define a expiração para a próxima meia-noite
        let midnight = calendar.date(byAdding: .day, value: 1, to: today)!
        
        let entry = SimpleEntry(date: today, shortcut: randomShortcut)
        let timeline = Timeline(entries: [entry], policy: .after(midnight))
        
        completion(timeline)
    }
}
