import Foundation

struct User: Equatable {
    let id: Int
    let username: String
    let email: String
    let fullName: String
    let imageURL: URL?
}
