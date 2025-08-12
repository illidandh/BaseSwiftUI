import Foundation
import Network
import Domain

@MainActor
@Observable public class UseCaseManager {
    
    public var client: Client
    
    public init(client: Client) {
        self.client = client
    }
    
    public func createLoginUseCase() -> LoginUseCaseProtocol {
        return LoginUseCase(client: client,
                            authManager: AuthManager.shared)
    }
    
    public func createGetProfileUseCase() -> GetProfileUseCaseProtocol {
        return GetProfileUseCase(client: client,
                                 authManager: AuthManager.shared)
    }
}
