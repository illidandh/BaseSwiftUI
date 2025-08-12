import Foundation
import SwiftUI
import Auth
import Home
import Env

@MainActor
struct ProfileTab: View {
    
  @State private var routerPath = RouterPath()

  var body: some View {
    NavigationStack(path: $routerPath.path) {
        ProfileView()
        .withAppRouter()
        .withSheetDestinations(sheetDestinations: $routerPath.presentedSheet)
    }
    .environment(routerPath)
  }
}
