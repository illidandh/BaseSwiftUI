import Foundation
import Network
import Domain

public struct LoginUseCase: LoginUseCaseProtocol {
    
    private let client: Client
    private let authManager: AuthManager
    
    public init(client: Client, authManager: AuthManager) {
        self.client = client
        self.authManager = authManager
    }
    
    public func login(request: LoginRequest) async throws -> LoginModel {
        do {
            let response: LoginResponse = try await client.post(endpoint: Auth.login(request))
            let model = response.toDomainModel()
            await authManager.saveData(loginModel: model)
            return model
        } catch let error as ServerError {
            throw LoginError(error: error.message ?? "Something went wrong")
        } catch {
            throw LoginError(error: "Something went wrong")
        }
    }
}

public struct GetProfileUseCase: GetProfileUseCaseProtocol {
    
    private let client: Client
    private let authManager: AuthManager
    
    public init(client: Client, authManager: AuthManager) {
        self.client = client
        self.authManager = authManager
    }
    
    public func getProfile() async throws -> ProfileModel {
        let response: ProfileResponse = try await client.get(endpoint: Auth.profile)
        return response.toDomainModel()
    }
}
