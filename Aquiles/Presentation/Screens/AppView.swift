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

    // Cada aba com Search Bar tem seu próprio ViewModel.
    // Isso impede que texto, foco ou resultados da Biblioteca vazem para Favoritos/Configurações.
    @State private var librarySearchViewModel = AppContainer.shared.makeSearchViewModel()
    @State private var favoritesSearchViewModel = AppContainer.shared.makeSearchViewModel()
    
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
                                select(item)
                            }
                            
                        }
                        
                        Spacer()
                    }
                    .padding(8)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    // Figma › Material/Sidebar: cobre o vidro padrão do sistema (que puxa a cor do
                    // papel de parede) com o cinza do protótipo. ignoresSafeArea estende por baixo
                    // da área dos botões da janela.
                    .background(Color.DS.Material.sidebar.ignoresSafeArea())
                    .navigationSplitViewColumnWidth(258)
                    
                } detail: {
                    detailContent
                    .navigationSplitViewColumnWidth(min: 450, ideal: 600)
                }
                .frame(minWidth: 650, minHeight: 400)
            }
        }
        // Figma › Background/Window: fundo base da janela (claro #F4F4F4 / escuro #1C1C1E)
        .containerBackground(Color.DS.Background.window, for: .window)
        .background(
             WindowAccessor { window in
                 panelManager.appWindow = window
                 
                 guard let window else { return }
                 
                 window.isRestorable = false
                 
                 // enquanto o onboarding estiver ativo, a janela não pode ser redimensionada e o botão verde (zoom) fica desabilitado.
                 if !settingsViewModel.onBoardingDone {
                     window.styleMask.remove(.resizable)
                     window.standardWindowButton(.zoomButton)?.isEnabled = false
                 } else {
                     window.styleMask.insert(.resizable)
                     window.standardWindowButton(.zoomButton)?.isEnabled = true
                 }
             }
         )
        .onOpenURL { url in
            if url.scheme == "aquiles" && url.host == "library" {
                // Força o app a selecionar o menu de Biblioteca imediatamente
                withAnimation {
                    self.selectedItem = .library
                    resetAllSearchState()
                    libraryPath.removeLast(libraryPath.count)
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

    @ViewBuilder
    private var detailContent: some View {
        switch selectedItem {
        case .library:
            NavigationStack(path: $libraryPath) {
                libraryContent
                    .navigationDestination(for: Category.self) { category in
                        // ShortcutView cria seu PRÓPRIO searchViewModel internamente (isolado deste)
                        ShortcutView(selectedCategory: category)
                            .onAppear {
                                // Ao entrar em uma categoria, a busca da Biblioteca raiz sai de cena.
                                // A categoria possui sua própria busca dentro de ShortcutView.
                                librarySearchViewModel.reset()
                            }
                    }
                    .toolbar {
                        SearchScreenTitleToolbarItem(title: MenuItem.library.rawValue)

                        // A barra de busca da Biblioteca raiz só aparece quando NÃO se navegou pra dentro
                        if libraryPath.isEmpty {
                            SearchBarToolbarItem(
                                viewModel: librarySearchViewModel,
                                scope: .library
                            )
                        }
                    }
            }
            .id(MenuItem.library)
            // Overlay de histórico específico da busca da Biblioteca (usa librarySearchViewModel)
            .searchHistoryOverlay(viewModel: librarySearchViewModel, context: .app, scope: .library)

        case .favorites:
            NavigationStack {
                favoritesContent
                    .toolbar {
                        SearchScreenTitleToolbarItem(title: MenuItem.favorites.rawValue)

                        // Mesmo padrão da Biblioteca, mas com seu próprio viewModel e scope: .favorites
                        // (fetchResults no SearchViewModel filtra só os shortcuts com favorited == true)
                        SearchBarToolbarItem(
                            viewModel: favoritesSearchViewModel,
                            scope: .favorites
                        )
                    }
            }
            .id(MenuItem.favorites)
            .searchHistoryOverlay(viewModel: favoritesSearchViewModel, context: .app, scope: .favorites)

        case .settings:
            NavigationStack {
                SettingsView()
                    .navigationTitle(selectedItem.rawValue)
                    .toolbar {
                        SearchScreenTitleToolbarItem(title: MenuItem.settings.rawValue)
                    }
            }
            .id(MenuItem.settings)
        }
    }

    // Mesmo padrão de troca de conteúdo usado no painel (isSearching decide entre grade normal e resultados)
    @ViewBuilder
    private var libraryContent: some View {
        if librarySearchViewModel.isSearching {
            SearchContentView(
                searchViewModel: librarySearchViewModel,
                scope: .library,
                showsResultsHeader: false
            )
            .navigationTitle("Buscando em \"Biblioteca\"")
        } else {
            CategoriesView()
                .navigationTitle(MenuItem.library.rawValue)
        }
    }

    @ViewBuilder
    private var favoritesContent: some View {
        if favoritesSearchViewModel.isSearching {
            SearchContentView(
                searchViewModel: favoritesSearchViewModel,
                scope: .favorites,
                showsResultsHeader: false
            )
            .navigationTitle("Buscando em \"Favoritos\"")
        } else {
            FavoritesView(
                viewModel: AppContainer.shared.makeFavoritesViewModel(),
                windowOrigin: .app
            )
            .navigationTitle(MenuItem.favorites.rawValue)
        }
    }

    private func select(_ item: MenuItem) {
        guard selectedItem != item else { return }

        // Trocar de aba sempre reinicia a busca e remove foco.
        resetAllSearchState()
        selectedItem = item
        libraryPath.removeLast(libraryPath.count)
    }

    // Zera os DOIS viewModels de busca de uma vez (chamado ao trocar de aba ou via onOpenURL)
    private func resetAllSearchState() {
        librarySearchViewModel.reset()
        favoritesSearchViewModel.reset()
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
