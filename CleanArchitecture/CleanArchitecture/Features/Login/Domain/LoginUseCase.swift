import Foundation

enum LoginError: LocalizedError {
    case emptyUsername, shortPassword

    var errorDescription: String? {
        switch self {
        case .emptyUsername: return "Please enter your username."
        case .shortPassword: return "Password must be at least 6 characters."
        }
    }
}

struct LoginUseCase {
    let repository: AuthRepository

    func execute(username: String, password: String) async throws -> User
    {
        
        let name = username.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { throw LoginError.emptyUsername }
        
        guard password.count >= 6 else { throw LoginError.shortPassword }
        return try await repository.login(username: name, password: password)
    }
}
