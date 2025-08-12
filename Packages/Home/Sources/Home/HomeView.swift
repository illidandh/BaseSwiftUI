import SwiftUI
import Env
import Network
import CommonUI

@MainActor
public struct HomeView: View {
    
    @Environment(AuthManager.self) private var authManager
    @Environment(UseCaseManager.self) private var useCases
    @Environment(RouterPath.self) private var routerPath
    
    @State private var viewModel: HomeViewModel
    
    public init() {
        self.viewModel = .init()
    }
    
    public var body: some View {
        VStack(spacing: 0) {
            Button {
                routerPath.navigate(to: .profile)
            } label: {
                HStack {
                    Text("Go to Profile")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal, 30)
            
            List {
                ForEach(1...20, id: \.self) { index in
                    HStack {
                        Text("Item \(index)")
                            .foregroundColor(.primary)
                        Spacer()
                        Text("\(index)")
                            .foregroundColor(.secondary)
                    }
                    .contentShape(Rectangle()) 
                    .onTapGesture {
                        routerPath.navigate(to: .homeDetail(index: "\(index)"))
                    }
                }
            }
            .listStyle(PlainListStyle())
        }.navigationTitle("Home")
    }
}

#Preview {
    HomeView()
        .environment(AuthManager.shared)
        .environment(UseCaseManager(client: .init(env: .stg)))
}
