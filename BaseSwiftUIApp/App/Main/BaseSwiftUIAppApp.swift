import SwiftUI
import CommonUI
import Env
import Network
import Domain

@main
struct BaseSwiftUIApp: App {
    
    @UIApplicationDelegateAdaptor private var appDelegate: AppDelegate
    
    @Environment(\.scenePhase) var scenePhase
    @Environment(\.openWindow) var openWindow
    
    @State var authManager = AuthManager.shared
    @State var useCases = UseCaseManager(client: .init(env: .stg))
    @State var selectedTab: AppTab = .home
    
    init() {
#if DEBUG
        // Enable "GraphReuseLogging" for debugging purpose
        // subsystem: "com.apple.SwiftUI" category: "GraphReuse"
        UserDefaults.standard.register(defaults: ["com.apple.SwiftUI.GraphReuseLogging": true])
#endif
    }
    
    var body: some Scene {
        WindowGroup(id: "MainWindow") {
            AppView(selectedTab: $selectedTab)
                .onAppear {
                    useCases.client = .init(env: .stg, accessToken: authManager.accessToken)
                }
                .environment(useCases)
                .environment(authManager)
                .onChange(of: authManager.accessToken) { oldValue, newValue in
                    useCases.client = .init(env: .stg, accessToken: newValue)
                }
        }
        .onChange(of: scenePhase) { _, newValue in
            handleScenePhase(scenePhase: newValue)
        }
    }
    
    func handleScenePhase(scenePhase: ScenePhase) {
        switch scenePhase {
        case .background:
            break
        case .active:
            break
        default:
            break
        }
    }
}

class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(
        _: UIApplication,
        didFinishLaunchingWithOptions _: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        return true
    }
    
    func application(
        _: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
    }
    
    func application(_: UIApplication, didFailToRegisterForRemoteNotificationsWithError _: Error) {}
    
    func application(_: UIApplication, didReceiveRemoteNotification _: [AnyHashable: Any]) async
    -> UIBackgroundFetchResult
    {
        return .noData
    }
    
    func application(
        _: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession,
        options _: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
        if connectingSceneSession.role == .windowApplication {
            configuration.delegateClass = SceneDelegate.self
        }
        return configuration
    }
}

