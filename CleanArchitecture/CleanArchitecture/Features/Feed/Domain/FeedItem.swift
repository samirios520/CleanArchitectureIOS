import Foundation

struct FeedItem: Identifiable, Equatable {
    let id: Int
    let title: String
    let body: String
    let tags: [String]
    let likes: Int
    let views: Int
}

struct FeedPage {
    let items: [FeedItem]
    let hasMore: Bool
}
