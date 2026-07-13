//
//  AppView.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 23/06/26.
//

import SwiftUI
import SwiftData

enum MenuItem: String, CaseIterable, Identifiable {
    case library = "Biblioteca"
    case favorites = "Favoritos"
    case settings = "Configurações"
    
    var id: MenuItem { self }
}

struct AppView: View {
    
    @EnvironmentObject private var panelManager: PanelManager
    
    @State private var selectedItem: MenuItem = .library
    @State private var libraryPath = NavigationPath()
    @State private var settingsViewModel = AppContainer.shared.makeSettingsViewModel()
    
    // Instancia o gerenciador de busca principal que cuidará das pesquisas na janela do app
    @State private var searchViewModel = AppContainer.shared.makeSearchViewModel()
    
    // Define onde a busca deve procurar dependendo de qual aba do menu lateral está selecionada
    private var currentScope: SearchScope {
        switch selectedItem {
        case .library:
            return .library     // Busca na biblioteca inteira
        case .favorites:
            return .favorites   // Filtra e busca apenas entre os favoritos
        case .settings:
            return .library
        }
    }
    
    var body: some View {
        Group {
            // INTERCEPTOR GLOBAL: Se o onboarding ainda não foi concluído, mostra apenas a tela de Onboarding
            if !settingsViewModel.onBoardingDone {
                OnboardView(viewModel: AppContainer.shared.makeOnboardViewModel(settingsViewModel: settingsViewModel))
            } else {
                // Fluxo normal do aplicativo quando o onboarding já foi feito
                NavigationSplitView {
                    
                    VStack(spacing: 8){
                        
                        ForEach(MenuItem.allCases){ item in
                            
                            SideBarButton(
                                title: item.rawValue,
                                systemImage: icon(for: item),
                                isSelected: selectedItem == item
                            ){
                                selectedItem = item
                                libraryPath.removeLast(libraryPath.count) // Clear path when switching tabs
                            }
                            
                        }
                        
                        Spacer()
                    }
                    .padding(8)
                    .navigationSplitViewColumnWidth(258)
                    
                } detail: {
                    Group {
                        // INTERCEPTOR: Se o usuário iniciou uma busca, congela a aba atual do app
                        // e joga na tela a View de resultados da pesquisa global.
                        if searchViewModel.isSearching && selectedItem != .settings {
                            NavigationStack {
                                SearchContentView(
                                    searchViewModel: searchViewModel,
                                    scope: currentScope,
                                    showsResultsHeader: false
                                )
                                .navigationTitle("Buscando em \"\(currentScope.title)\"")
                               // .toolbar { searchToolbarItem }
                            }
                        } else {
                            // Fluxo de visualização padrão caso o usuário NÃO esteja pesquisando nada
                            switch selectedItem {
                            case .library:
                                NavigationStack(path: $libraryPath) {
                                    CategoriesView()
                                        .navigationTitle(selectedItem.rawValue)
                                        //.toolbar { searchToolbarItem }
                                       
                                }
                                .id(MenuItem.library)
                                
                            case .favorites:
                                NavigationStack {
                                    FavoritesView(
                                        viewModel: AppContainer.shared.makeFavoritesViewModel(), windowOrigin: .app
                                    )
                                    .navigationTitle(selectedItem.rawValue)
                                    //.toolbar { searchToolbarItem }
                                }
                                .id(MenuItem.favorites)
                                
                            case .settings:
                                NavigationStack {
                                    SettingsView()
                                        .navigationTitle(selectedItem.rawValue)
                                }
                                .id(MenuItem.settings)
                            }
                        }
                    }
                    .navigationSplitViewColumnWidth(min: 450, ideal: 600)
                }
                .toolbar { searchToolbarItem }
                // Aplica o histórico flutuante configurado para seguir a barra superior da janela principal
                .searchHistoryOverlay(viewModel: searchViewModel, context: .app, scope: currentScope)
                // Aplicado só aqui (não no Group inteiro) para não "diluir" o tamanho fixo do
                // OnboardView aos olhos do .windowResizability(.contentSize) na Scene — assim o
                // SwiftUI trava o resize do onboarding automaticamente, sem código manual extra.
                .frame(minWidth: 650, minHeight: 400)
            }
        }
        // Modificadores de tamanho e background aplicados ao container externo (serve para ambas as interfaces)
        .frame(minWidth: 750, minHeight: 400)
        .background(
            WindowAccessor { window in
                panelManager.appWindow = window
                
                guard let window else { return }
                
                window.isRestorable = false
            }
        )
        .onChange(of: selectedItem, { _, newValue in
            searchViewModel.clearSearch()
        })
        .onOpenURL { url in
            if url.scheme == "aquiles" && url.host == "library" {
                // Força o app a selecionar o menu de Biblioteca imediatamente
                withAnimation {
                    self.selectedItem = .library
                }
                
                // Opcional: Traz a janela do macOS para a frente caso ela esteja oculta/atrás
                NSApp.activate(ignoringOtherApps: true)
                
                panelManager.closePanel()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("OnboardingReset"))) { _ in
            settingsViewModel.fetch()
        }
        
    }

    // MARK: - Injeção da Barra de Busca na Toolbar Principal do Mac
    @ToolbarContentBuilder
    private var searchToolbarItem: some ToolbarContent {
        if #available(macOS 26.0, *) {
            ToolbarItem(placement: .navigation) {
                Text(selectedItem.rawValue)
                    .font(.system(size: 18,
                                   weight: .bold,
                                   design: .serif))
                    .padding(.leading, 14)
                    .fixedSize()
            }
            .sharedBackgroundVisibility(.hidden)

            if selectedItem != .settings {
                ToolbarItemGroup(placement: .primaryAction) {
                    Spacer()
                    SearchBarView(viewModel: searchViewModel, context: .app, scope: currentScope)
                        .frame(width: 260)
                        .padding(.trailing, 25)
                        .fixedSize()
                }
                .sharedBackgroundVisibility(.hidden)
            }
        } else {
            ToolbarItem(placement: .navigation) {
                Text(selectedItem.rawValue)
                    .font(.title3.weight(.semibold))
                    .fixedSize()
            }

            if selectedItem != .settings {
                ToolbarItemGroup(placement: .primaryAction) {
                    Spacer()
                    SearchBarView(viewModel: searchViewModel, context: .app, scope: currentScope)
                        .frame(width: 260)
                        .padding(.trailing, 25)
                        .fixedSize()
                }
            }
        }
    }
    
    private func icon(for item: MenuItem) -> String {
        switch item {
        case .library:   return "keyboard"
        case .favorites: return "star"
        case .settings:  return "gear"
        }
    }
}

#Preview {
    AppView()
}


