import Foundation

struct FetchFeedUseCase {
    let repository: FeedRepository
    let pageSize = 10

    func execute(page: Int) async throws -> FeedPage {
        try await repository.fetchFeed(page: page, pageSize: pageSize)
    }
}
