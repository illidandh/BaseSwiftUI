import Foundation
import SwiftUI
import Network

public struct ProfileModel: Sendable {
    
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

public extension ProfileResponse {
    
    func toDomainModel() -> ProfileModel {
        return ProfileModel(firstName: firstName,
                            lastName: lastName,
                            maidenName: maidenName,
                            age: age,
                            email: email)
    }
}
