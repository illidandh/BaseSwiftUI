import Combine
import Foundation
import SwiftUI

public enum RouterDestination: Hashable {
  case homeDetail(index: String)
  case profile
}

public enum SheetDestination: Identifiable, Hashable {
  public static func == (lhs: SheetDestination, rhs: SheetDestination) -> Bool {
    lhs.id == rhs.id
  }

  public func hash(into hasher: inout Hasher) {
    hasher.combine(id)
  }

  case popupNotice(title: String, message: String)

  public var id: String {
    switch self {
    case .popupNotice:
      "popupNotice"
    }
  }
}

@MainActor
@Observable public class RouterPath {
  public var urlHandler: ((URL) -> OpenURLAction.Result)?

  public var path: [RouterDestination] = []
  public var presentedSheet: SheetDestination?

  public init() {}

  public func navigate(to: RouterDestination) {
    path.append(to)
  }
}
