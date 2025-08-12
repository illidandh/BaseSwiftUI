import Foundation
import SwiftUI
import Auth
import Home

@MainActor
enum AppTab: Int, Identifiable, Hashable, CaseIterable, Codable {
    case home
    case profile
    
    nonisolated var id: Int {
        rawValue
    }
    
    @ViewBuilder
    func makeContentView(selectedTab: Binding<AppTab>) -> some View {
        switch self {
        case .home:
            HomeTab()
        case .profile:
            ProfileTab()
        }
    }
    
    @ViewBuilder
    var label: some View {
        Label(title, systemImage: iconName)
    }
    
    var title: LocalizedStringKey {
        switch self {
        case .home:
            "tab.home"
        case .profile:
            "tab.profile"
        }
    }
    
    var iconName: String {
        switch self {
        case .home:
            "rectangle.stack"
        case .profile:
            "chart.line.uptrend.xyaxis"
        }
    }
}

@MainActor
@Observable
class AppTabs {
    enum TabEntries: String {
        case first, second
    }
    
    class Storage {
        @AppStorage(TabEntries.first.rawValue) var firstTab = AppTab.home
        @AppStorage(TabEntries.second.rawValue) var secondTab = AppTab.profile
    }
    
    private let storage = Storage()
    public static let shared = AppTabs()
    
    var tabs: [AppTab] {
        [firstTab, secondTab]
    }
    
    var firstTab: AppTab {
        didSet {
            storage.firstTab = firstTab
        }
    }
    
    var secondTab: AppTab {
        didSet {
            storage.secondTab = secondTab
        }
    }
    
    private init() {
        firstTab = storage.firstTab
        secondTab = storage.secondTab
    }
}
