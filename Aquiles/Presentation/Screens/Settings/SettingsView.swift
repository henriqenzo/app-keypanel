//
//  SettingsView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

struct SettingsView: View {
    
    @State private var viewModel: SettingsViewModel = AppContainer.shared.makeSettingsViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                @Bindable var bindings = viewModel
                
                MenuBarIconPickerView(selectedIcon: $bindings.menuBarIconStyle)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    .onChange(of: viewModel.menuBarIconStyle) { oldValue, newValue in
                        viewModel.save()
                    }
                
                DSDivider()
                
                MenuBarToggleView(showMenuBarIcon: $bindings.showMenuBarIcon)
                    .onChange(of: viewModel.showMenuBarIcon) { oldValue, newValue in
                        viewModel.save()
                    }
                
                DSDivider()
                
                LaunchAtLoginToggleView(launchAtLogin: $bindings.launchAtLogin)
                    .onChange(of: viewModel.launchAtLogin) { oldValue, newValue in
                        viewModel.updateLaunchAtLogin(enabled: newValue)
                        viewModel.save()
                    }
                
                DSDivider()
                
                // Permite ao usuário revisitar o onboarding sempre que quiser,
                // por exemplo pra relembrar algum atalho ou funcionalidade do app.
                Button {
                    viewModel.resetOnboarding()
                } label: {
                    Label("Rever introdução do app", systemImage: "arrow.counterclockwise")
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    SettingsView()
}
