import Foundation
import Network

public protocol LoginUseCaseProtocol: Sendable {
    func login(request: LoginRequest) async throws -> LoginModel
}

public protocol GetProfileUseCaseProtocol: Sendable {
    func getProfile() async throws -> ProfileModel
}
