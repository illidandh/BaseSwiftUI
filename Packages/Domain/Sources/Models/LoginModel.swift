import Foundation
import SwiftUI
import Network

public struct LoginModel: Sendable {
    
    public let username: String?
    public let email: String?
    public let firstName: String?
    public let lastName: String?
    public let gender: String?
    public let image: String?
    public let accessToken: String
    public let refreshToken: String
    
    public init(username: String?, email: String?, firstName: String?, lastName: String?, gender: String?, image: String?, accessToken: String, refreshToken: String) {
        self.username = username
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.gender = gender
        self.image = image
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}

public struct LoginError: Error {
    
    public let error: String
    
    public init(error: String) {
        self.error = error
    }
}

public extension LoginResponse {
    
    func toDomainModel() -> LoginModel {
        return LoginModel(username: username,
                          email: email,
                          firstName: firstName,
                          lastName: lastName,
                          gender: gender,
                          image: image,
                          accessToken: accessToken,
                          refreshToken: refreshToken)
    }
}
