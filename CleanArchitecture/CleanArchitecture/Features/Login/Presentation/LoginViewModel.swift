import Foundation
import Combine
@MainActor
final class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let loginUseCase: LoginUseCase
    private let session: AppSession

    init(loginUseCase: LoginUseCase, session: AppSession) {
        self.loginUseCase = loginUseCase
        self.session = session
    }

    func login() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            session.user = try await loginUseCase.execute(username: username, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
