import Foundation
import KeychainSwift
import Domain

@MainActor
@Observable public class AuthManager {
    
    public static let shared = AuthManager()
    private let keyChain = KeychainSwift()
    
    public var accessToken: String = ""
    public var userProfile: LoginModel?
    
    public var isLogged: Bool {
        return !accessToken.isEmpty
    }
    
    public init() {
        accessToken = getToken()
    }
    
    public func logOut() {
        accessToken = ""
        deleteToken()
    }
    
    public func saveData(loginModel: LoginModel) {
        userProfile = loginModel
        saveToken(token: loginModel.accessToken)
    }
    
    public func saveToken(token: String) {
        accessToken = token
        keyChain.set(token, forKey: KeychainKey.userToken.rawValue)
    }
    
    public func getToken() -> String {
        return keyChain.get(KeychainKey.userToken.rawValue) ?? ""
    }
    
    public func deleteToken() {
        keyChain.delete(KeychainKey.userToken.rawValue)
    }
}

public enum KeychainKey: String {
    
    case userToken
}
