import Foundation

struct FeedResponseDTO: Decodable {
    let posts: [FeedItemDTO]
    let total: Int
    let skip: Int
    let limit: Int
}

struct FeedItemDTO: Decodable {
    struct Reactions: Decodable { let likes: Int }
    let id: Int
    let title: String
    let body: String
    let tags: [String]
    let reactions: Reactions
    let views: Int

    func toDomain() -> FeedItem {
        FeedItem(id: id, title: title, body: body,
                 tags: tags, likes: reactions.likes, views: views)
    }
}
