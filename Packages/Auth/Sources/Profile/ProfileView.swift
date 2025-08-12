import SwiftUI
import Env
import Network
import CommonUI

@MainActor
public struct ProfileView: View {
    
    @Environment(AuthManager.self) private var authManager
    @Environment(UseCaseManager.self) private var useCases
    
    @State private var viewModel: ProfileViewModel
    
    public init() {
        self.viewModel = .init()
    }
    
    public var body: some View {
        ZStack {
            if let profile = viewModel.profileModel {
                VStack {
                    Text(profile.firstName ?? "No first name")
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                    
                    Text(profile.email ?? "No email")
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                    
                    Button {
                        authManager.logOut()
                    } label: {
                        HStack {
                            Text("Logout")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 30)
                }
            } else {
                EmptyView()
            }
            LoadingView(isVisible: $viewModel.isLoading)
        }
        .onAppear {
            viewModel.getProfileUseCase = useCases.createGetProfileUseCase()
        }
        .onViewDidLoad(perform: {
            Task {
                await viewModel.getProfile()
            }
        })
    }
}

#Preview {
    ProfileView()
        .environment(AuthManager.shared)
        .environment(UseCaseManager(client: .init(env: .stg)))
}
