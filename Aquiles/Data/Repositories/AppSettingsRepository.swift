//
//  AppSettingsRepository.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import Foundation
import SwiftData

final class AppSettingsRepository: AppSettingsRepositoryProtocol {
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func fetch() -> AppSettings? {

        let fetchDescriptor = FetchDescriptor<AppSettingsEntity>()
        
        do {
            let entities = try context.fetch(fetchDescriptor)
            
            if let firstEntity = entities.first {

                return AppSettings(
                    id: firstEntity.id,
                    menuBarIconStyle: firstEntity.menuBarIconStyle,
                    showMenuBarIcon: firstEntity.showMenuBarIcon,
                    launchAtLogin: firstEntity.launchAtLogin,
                    onBoardingDone: firstEntity.onBoardingDone
                )
            }
        } catch {
            print("Erro ao buscar as configurações: \(error)")
        }
        
        return nil
    }
    
    func save(_ settings: AppSettings) {
        
        
        let entityToSave = AppSettingsEntity(
            id: settings.id,
            menuBarIconStyle: settings.menuBarIconStyle,
            showMenuBarIcon: settings.showMenuBarIcon,
            launchAtLogin: settings.launchAtLogin,
            onBoardingDone: settings.onBoardingDone
        )
        
        context.insert(entityToSave)
        
        do {
            try context.save()
            print("salve")
        } catch {
            print("Erro ao tentar salvar as configurações: \(error)")
        }
    }
    
    func markOnboardingDone() {

        let fetchDescriptor = FetchDescriptor<AppSettingsEntity>()
        
        do {
            
            let entities = try context.fetch(fetchDescriptor)
            
            if let firstEntity = entities.first {
                
                firstEntity.onBoardingDone = true
                try context.save()
                
            } else {
                
                let newEntity = AppSettingsEntity(
                    id: UUID(),
                    menuBarIconStyle: "star.circle.fill",
                    showMenuBarIcon: true,
                    launchAtLogin: false,
                    onBoardingDone: true
                )
                context.insert(newEntity)
                try context.save()
            }
        } catch {
            print("Erro ao tentar marcar o onboarding como concluído: \(error)")
        }
    }
}
