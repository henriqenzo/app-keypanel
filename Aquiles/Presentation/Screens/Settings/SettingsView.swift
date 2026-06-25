//
//  SettingsView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    

    @Environment(\.modelContext) private var context
    

    @State private var viewModel: SettingsViewModel?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                if let viewModel = viewModel {
                    
                    @Bindable var bindings = viewModel
                    
                    MenuBarIconPickerView(selectedIcon: $bindings.menuBarIconStyle)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom, 16)
                        .onChange(of: viewModel.menuBarIconStyle) { oldValue, newValue in
                            viewModel.save()
                        }
                    
                    Divider()
                    
                    MenuBarToggleView(showMenuBarIcon: $bindings.showMenuBarIcon)
                        .onChange(of: viewModel.showMenuBarIcon) { oldValue, newValue in
                            viewModel.save()
                        }
                    
                    Divider()
                    
                    LaunchAtLoginToggleView(launchAtLogin: $bindings.launchAtLogin)
                        .onChange(of: viewModel.launchAtLogin) { oldValue, newValue in
                            viewModel.updateLaunchAtLogin(enabled: newValue)
                            viewModel.save()
                        }
                    
                } else {
                    ProgressView()
                        .padding(32)
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading) 
        }
        .onAppear {

            if viewModel == nil {
                let repository = AppSettingsRepository(context: context)
                viewModel = SettingsViewModel(repository: repository)
            }
        }
    }
}

#Preview {

    SettingsView()
        .modelContainer(for: AppSettingsEntity.self, inMemory: true)
}
