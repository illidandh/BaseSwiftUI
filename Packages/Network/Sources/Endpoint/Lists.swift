import Foundation

public enum Lists: Endpoint {
  case lists

  public func path() -> String {
    switch self {
    case .lists:
      "lists"
    }
  }

  public func queryItems() -> [URLQueryItem]? {
    switch self {
    default:
      return nil
    }
  }
}

