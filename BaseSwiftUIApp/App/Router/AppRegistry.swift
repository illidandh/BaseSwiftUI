import Foundation
import SwiftUI
import Auth
import Home
import Env

@MainActor
extension View {
  func withAppRouter() -> some View {
    navigationDestination(for: RouterDestination.self) { destination in
      switch destination {
      case let .homeDetail(index):
          HomeDetailView(itemIndex: index)
      case .profile:
          ProfileView()
      }
    }
  }

  func withSheetDestinations(sheetDestinations: Binding<SheetDestination?>) -> some View {
    sheet(item: sheetDestinations) { destination in
      switch destination {
      case let .popupNotice(title, message):
          EmptyView()
//        StatusEditor.MainView(mode: .replyTo(status: status))
//          .withEnvironments()
      }
    }
  }

  func withEnvironments() -> some View {
    environment(UseCaseManager(client: .init(env: .stg)))
  }
}
