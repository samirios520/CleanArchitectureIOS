import Foundation

struct LoginResponseDTO: Decodable {
    let id: Int
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let image: String?
    let accessToken: String

    func toDomain() -> User {
        User(id: id,
             username: username,
             email: email,
             fullName: "\(firstName) \(lastName)",
             imageURL: image.flatMap(URL.init(string:)))
    }
}
