import Foundation
import Domain
import Network
import SwiftUI

@MainActor
@Observable class LoginViewModel {
    
    var loginUseCase: LoginUseCaseProtocol?
    
    var userName: String = ""
    var passWord: String = ""
    var isLoading: Bool = false
    var showError: Bool = false
    var errorMessage: String = ""
    var isLoginButtonDisable: Bool {
        return userName.isEmpty || passWord.isEmpty || isLoading
    }
    var opacityLoginButton: Double {
        return (userName.isEmpty || passWord.isEmpty) ? 0.6 : 1.0
    }
    
    init() {}
    
    func login() async {
        guard let loginUseCase else { return }
        do {
            isLoading = true
            let request: LoginRequest = .init(username: userName,
                                              password: passWord)
            let _: LoginModel =
            try await loginUseCase.login(request: request)
            isLoading = false
        } catch {
            isLoading = false
            showError = true
            if let error = error as? LoginError {
                errorMessage = error.error
            } else {
                errorMessage = "Something went wrong!"
            }
        }
    }
}
