import Foundation

final class AuthRepositoryImpl: AuthRepository {
    private let client: HTTPClient
    private let tokenStorage: TokenStorage

    init(client: HTTPClient, tokenStorage: TokenStorage) {
        self.client = client
        self.tokenStorage = tokenStorage
    }

    func login(username: String, password: String) async throws -> User {
        var request = URLRequest(url: URL(string: "https://dummyjson.com/auth/login")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: [
            "username": username,
            "password": password,
            "expiresInMins": 30
        ])
        let dto: LoginResponseDTO = try await client.send(request)
        try tokenStorage.save(dto.accessToken)
        return dto.toDomain()
    }

    func logout() { tokenStorage.clear() }
}
