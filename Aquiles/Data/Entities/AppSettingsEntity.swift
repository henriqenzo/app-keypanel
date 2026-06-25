//
//  AppSettingsEntity.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation
import SwiftData

@Model
final class AppSettingsEntity: Identifiable {
    
    @Attribute(.unique) var id: UUID
    var menuBarIconStyle: String
    var showMenuBarIcon: Bool
    var launchAtLogin: Bool
    var onBoardingDone: Bool = false
    
    init(id: UUID, menuBarIconStyle: String, showMenuBarIcon: Bool = true, launchAtLogin: Bool, onBoardingDone: Bool = false) {
        self.id = id
        self.menuBarIconStyle = menuBarIconStyle
        self.showMenuBarIcon = showMenuBarIcon
        self.launchAtLogin = launchAtLogin
        self.onBoardingDone = onBoardingDone
    }
}


