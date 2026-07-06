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
                    List(MenuItem.allCases, selection: $selectedItem) { item in
                        Label(item.rawValue, systemImage: icon(for: item))
                    }
                    .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 400)
                } detail: {
                    NavigationStack {
                        Group {
                            // INTERCEPTOR: Se o usuário iniciou uma busca, congela a aba atual do app
                            // e joga na tela a View de resultados da pesquisa global.
                            if searchViewModel.isSearching {
                                SearchContentView(
                                    searchViewModel: searchViewModel,
                                    scope: currentScope,
                                    showsResultsHeader: false
                                )
                                .navigationTitle("Buscando em \"\(currentScope.title)\"")
                                .toolbar { searchToolbarItem }
                            } else {
                                // Fluxo de visualização padrão caso o usuário NÃO esteja pesquisando nada
                                switch selectedItem {
                                case .library:
                                    CategoriesView()
                                        .navigationTitle(selectedItem.rawValue)
                                        .toolbar { searchToolbarItem }
                                    
                                case .favorites:
                                    FavoritesView(
                                        viewModel: AppContainer.shared.makeFavoritesViewModel(), windowOrigin: .app
                                    )
                                    .navigationTitle(selectedItem.rawValue)
                                    .toolbar { searchToolbarItem }
                                    
                                case .settings:
                                    SettingsView()
                                        .navigationTitle(selectedItem.rawValue)
                                }
                            }
                        }
                    }
                    .navigationSplitViewColumnWidth(min: 450, ideal: 600)
                }
                // Aplica o histórico flutuante configurado para seguir a barra superior da janela principal
                .searchHistoryOverlay(viewModel: searchViewModel, context: .app, scope: currentScope)
                // Aplicado só aqui (não no Group inteiro) para não "diluir" o tamanho fixo do
                // OnboardView aos olhos do .windowResizability(.contentSize) na Scene — assim o
                // SwiftUI trava o resize do onboarding automaticamente, sem código manual extra.
                .frame(minWidth: 650, minHeight: 400)
            }
        }
        .background(
            WindowAccessor { window in
                panelManager.appWindow = window
                
                guard let window else { return }
                
                // Impede o macOS de restaurar o estado salvo desta janela em relançamentos.
                // Sem isso, o Window State Restoration reintroduz o styleMask antigo (inclusive
                // .resizable) DEPOIS do nosso código rodar, sobrescrevendo a trava de
                // redimensionamento do onboarding.
                // A titlebar agora é escondida nativamente via .windowStyle(.hiddenTitleBar)
                // na Scene (AquilesApp.swift), então não precisamos mais configurar isso aqui.
                window.isRestorable = false
            }
        )
        // Só existe pra facilitar testes: quando o botão de debug em Configurações reseta o
        // onboarding, recarrega esse settingsViewModel pra voltar ao OnboardView na hora,
        // sem precisar fechar e reabrir o app.
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("OnboardingReset"))) { _ in
            settingsViewModel.fetch()
        }
    }

    // MARK: - Injeção da Barra de Busca na Toolbar Principal do Mac
    @ToolbarContentBuilder
    private var searchToolbarItem: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            SearchBarView(viewModel: searchViewModel, context: .app, scope: currentScope)
                .frame(width: 260, height: 28) // Altura padrão bem adaptada para o design do macOS
                .clipped()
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
