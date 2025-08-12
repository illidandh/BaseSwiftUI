import Foundation

public enum Auth: Endpoint {
    
    case login(LoginRequest)
    case profile
    
    public func path() -> String {
        switch self {
        case .login:
            "auth/login"
        case .profile:
            "auth/me"
        }
    }
    
    public var jsonValue: Encodable? {
        switch self {
        case let .login(loginRequest):
            return loginRequest
        case .profile:
            return nil
        }
    }
    
    public func queryItems() -> [URLQueryItem]? {
        switch self {
        case .login, .profile:
            return nil
        }
    }
}


