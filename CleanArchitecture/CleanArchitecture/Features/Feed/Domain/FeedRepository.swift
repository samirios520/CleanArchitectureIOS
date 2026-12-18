import Foundation

protocol FeedRepository {
    func fetchFeed(page: Int, pageSize: Int) async throws -> FeedPage
}
