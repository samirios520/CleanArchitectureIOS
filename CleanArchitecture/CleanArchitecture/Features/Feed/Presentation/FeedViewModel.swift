import Foundation
import Combine
@MainActor
final class FeedViewModel: ObservableObject {
    @Published private(set) var items: [FeedItem] = []
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let fetchFeed: FetchFeedUseCase
    private var page = 0
    private var hasMore = true

    init(fetchFeed: FetchFeedUseCase) { self.fetchFeed = fetchFeed }

    func loadInitial() async {
        guard items.isEmpty else { return }
        await loadNext()
    }

    func refresh() async {
        page = 0
        hasMore = true
        items = []
        await loadNext()
    }

    func loadMoreIfNeeded(current item: FeedItem) async {
        guard item.id == items.last?.id else { return }
        await loadNext()
    }

    private func loadNext() async {
        guard !isLoading, hasMore else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let result = try await fetchFeed.execute(page: page)
            items += result.items
            hasMore = result.hasMore
            page += 1
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
