//
//  AppSettings.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import Foundation

struct AppSettings: Identifiable {
    
    var id: UUID = UUID()
    let menuBarIconStyle: String
    let showMenuBarIcon: Bool
    let launchAtLogin: Bool
    let onBoardingDone: Bool
    
}
