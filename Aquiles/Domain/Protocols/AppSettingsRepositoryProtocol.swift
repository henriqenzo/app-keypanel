//
//  AppSettingsRepositoryProtocol.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation

protocol AppSettingsRepositoryProtocol {
    
    func fetch() -> AppSettings?
    
    func save(_ settings: AppSettings)
    
    func markOnboardingDone()

}
