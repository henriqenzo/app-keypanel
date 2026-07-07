//
//  FavoriteIntent.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 02/07/26.
//

import WidgetKit
import AppIntents
import SwiftData

struct ToggleFavoriteIntent: AppIntent {
    static var title: LocalizedStringResource = "Alternar Favorito"
    static var isDiscoverable: Bool = false
    
    @Parameter(title: "Shortcut ID")
    var shortcutIdString: String
    
    init() {}
    
    init(shortcutId: UUID) {
        self.shortcutIdString = shortcutId.uuidString
    }
    
    @MainActor
    func perform() async throws -> some IntentResult {
        guard let shortcutId = UUID(uuidString: shortcutIdString) else {
            return .result()
        }
        
        let repository = WidgetContainer.shared.makeFavoriteRepository()
        try repository.toggleFavorite(shortcutId: shortcutId)
        
        WidgetCenter.shared.reloadAllTimelines()
        
        DistributedNotificationCenter.default().postNotificationName(
            .didUpdateFavoriteFromWidget,
            object: nil,
            userInfo: nil,
            deliverImmediately: true
        )
        
        return .result()
    }
}
