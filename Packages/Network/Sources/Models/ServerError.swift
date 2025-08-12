import Foundation

public struct ServerError: Decodable, Error {
  public let message: String?
  public var httpCode: Int?
}

extension ServerError: Sendable {}
