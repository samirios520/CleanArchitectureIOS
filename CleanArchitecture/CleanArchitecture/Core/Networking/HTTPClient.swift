import Foundation

enum APIError: LocalizedError {
    case invalidResponse
    case server(status: Int, message: String?)

    var errorDescription: String? {
        switch self {
        case .invalidResponse: return "Invalid server response."
        case .server(let status, let message): return message ?? "Request failed (\(status))."
        }
    }
}

protocol HTTPClient {
    func send<T: Decodable>(_ request: URLRequest) async throws -> T
}

struct URLSessionHTTPClient: HTTPClient {
    private let session: URLSession
    init(session: URLSession = .shared) { self.session = session }

    func send<T: Decodable>(_ request: URLRequest) async throws -> T {
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
        guard (200..<300).contains(http.statusCode) else {
            let message = (try? JSONDecoder().decode(ServerMessage.self, from: data))?.message
            throw APIError.server(status: http.statusCode, message: message)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }

    private struct ServerMessage: Decodable { let message: String }
}
