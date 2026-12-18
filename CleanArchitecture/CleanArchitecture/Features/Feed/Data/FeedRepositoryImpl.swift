import Foundation

final class FeedRepositoryImpl: FeedRepository {
    private let client: HTTPClient
    init(client: HTTPClient) { self.client = client }

    func fetchFeed(page: Int, pageSize: Int) async throws -> FeedPage {
        let skip = page * pageSize
        let url = URL(string: "https://dummyjson.com/posts?limit=\(pageSize)&skip=\(skip)")!
        let dto: FeedResponseDTO = try await client.send(URLRequest(url: url))
        return FeedPage(items: dto.posts.map { $0.toDomain() },
                        hasMore: dto.skip + dto.posts.count < dto.total)
    }
}
