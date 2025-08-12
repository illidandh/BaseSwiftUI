import SwiftUI
import Env
import CommonUI
import Auth

@MainActor
struct AppView: View {
    
    @Environment(\.openWindow) var openWindow
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @Environment(AuthManager.self) private var authmanager
    
    @Binding var selectedTab: AppTab
    
    @State var appTabs = AppTabs.shared
    @State var selectedTabScrollToTop: Int = -1
    @State var isLoggedIn: Bool = false
    
    var body: some View {
        if authmanager.isLogged {
            tabBarView
        } else {
            LoginView()
        }
    }
    
    var availableTabs: [AppTab] {
        return appTabs.tabs
    }
    
    @ViewBuilder
    var tabBarView: some View {
        TabView(
            selection: .init(
                get: {
                    selectedTab
                },
                set: { newTab in
                    updateTab(with: newTab)
                })
        ) {
            ForEach(availableTabs) { tab in
                tab.makeContentView(selectedTab: $selectedTab)
                    .tabItem {
                        tab.label
                            .environment(\.symbolVariants, tab == selectedTab ? .fill : .none)
                    }
                    .tag(tab)
                    .badge(badgeFor(tab: tab))
                    .toolbarBackground(.visible, for: .tabBar)
            }
        }
        .environment(\.selectedTabScrollToTop, selectedTabScrollToTop)
    }
    
    private func updateTab(with newTab: AppTab) {
        if selectedTab == newTab {
            selectedTabScrollToTop = newTab.rawValue
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                selectedTabScrollToTop = -1
            }
        } else {
            selectedTabScrollToTop = -1
        }
        
        selectedTab = newTab
    }
    
    private func badgeFor(tab: AppTab) -> Int {
        return 0
    }
}

#Preview {
    AppView(selectedTab: .constant(.home))
}
