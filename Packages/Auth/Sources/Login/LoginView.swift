import SwiftUI
import Env
import Network
import CommonUI

@MainActor
public struct LoginView: View {
    
    @Environment(UseCaseManager.self) private var useCases
    
    @State private var viewModel: LoginViewModel
    
    public init() {
        self.viewModel = .init()
    }
    
    public var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 30) {
                    headerView
                    textFieldView
                    buttonView
                    if viewModel.showError {
                        Text(viewModel.errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30)
                    }
                    Spacer()
                }
                .padding()
                LoadingView(isVisible: $viewModel.isLoading)
            }
            .navigationBarHidden(true)
            .onAppear {
                viewModel.loginUseCase = useCases.createLoginUseCase()
            }
        }
    }
    
    @ViewBuilder
    private var headerView: some View {
        VStack(spacing: 10) {
            Image(systemName: "app.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("Welcome Back")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Sign in to continue")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.top, 50)
    }
    
    @ViewBuilder
    private var textFieldView: some View {
        VStack(spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Username")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                TextField("Enter your username", text: $viewModel.userName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
            }
            VStack(alignment: .leading, spacing: 8) {
                Text("Password")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                SecureField("Enter your password", text: $viewModel.passWord)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
        }
        .padding(.horizontal, 30)
    }
    
    @ViewBuilder
    private var buttonView: some View {
        Button {
            Task {
                hideKeyboard()
                await viewModel.login()
            }
        } label: {
            HStack {
                Text("Login")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .disabled(viewModel.isLoginButtonDisable)
        .opacity(viewModel.opacityLoginButton)
        .padding(.horizontal, 30)
    }
}

#Preview {
    LoginView()
        .environment(UseCaseManager(client: .init(env: .stg)))
}
