import Foundation
import SwiftUI
import Auth
import Home
import Env

@MainActor
struct HomeTab: View {
    
  @State private var routerPath = RouterPath()

  var body: some View {
    NavigationStack(path: $routerPath.path) {
        HomeView()
        .withAppRouter()
        .withSheetDestinations(sheetDestinations: $routerPath.presentedSheet)
    }
    .environment(routerPath)
  }
}
