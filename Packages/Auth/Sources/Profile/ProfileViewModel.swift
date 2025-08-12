import Foundation
import Domain
import Network
import SwiftUI

@MainActor
@Observable class ProfileViewModel {
    
    var isLoading: Bool = false
    var getProfileUseCase: GetProfileUseCaseProtocol?
    var profileModel: ProfileModel?
    
    init() {}
    
    func getProfile() async {
        guard let getProfileUseCase else { return }
        do {
            isLoading = true
            profileModel = try await getProfileUseCase.getProfile()
            isLoading = false
        } catch {
            isLoading = false
        }
    }
}
