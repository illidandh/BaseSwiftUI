import Foundation
import SwiftUI

public struct LoginResponse: Codable, Sendable {
    public let id: Int?
    public let username: String?
    public let email: String?
    public let firstName: String?
    public let lastName: String?
    public let gender: String?
    public let image: String?
    public let accessToken: String
    public let refreshToken: String
    
    public init(id: Int?, username: String?, email: String?, firstName: String?, lastName: String?, gender: String?, image: String?, accessToken: String, refreshToken: String) {
        self.id = id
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

public struct LoginRequest: Codable, Sendable {
    
    public let username: String
    public let password: String
    
    public init(username: String, password: String) {
        self.username = username
        self.password = password
    }
}

public struct ProfileResponse: Codable, Sendable {
    
    public let firstName: String?
    public let lastName: String?
    public let maidenName: String?
    public let age: Int?
    public let email: String?
    
    public init(firstName: String?, lastName: String?, maidenName: String?, age: Int?, email: String?) {
        self.firstName = firstName
        self.lastName = lastName
        self.maidenName = maidenName
        self.age = age
        self.email = email
    }
}
