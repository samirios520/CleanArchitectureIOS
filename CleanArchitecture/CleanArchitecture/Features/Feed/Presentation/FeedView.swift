import SwiftUI

struct FeedView: View {
    @StateObject var viewModel: FeedViewModel
    let user: User
    let onLogout: () -> Void

    init(viewModel: @autoclosure @escaping () -> FeedViewModel,
         user: User, onLogout: @escaping () -> Void) {
        _viewModel = StateObject(wrappedValue: viewModel())
        self.user = user
        self.onLogout = onLogout
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.items) { item in
                    FeedRow(item: item)
                        .task { await viewModel.loadMoreIfNeeded(current: item) }
                }
                if viewModel.isLoading {
                    HStack { Spacer(); ProgressView(); Spacer() }
                }
                if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.red).font(.footnote)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Hi, \(user.fullName.components(separatedBy: " ").first ?? "")")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Log out", action: onLogout)
                }
            }
            .refreshable { await viewModel.refresh() }
            .task { await viewModel.loadInitial() }
        }
    }
}

private struct FeedRow: View {
    let item: FeedItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.title.capitalized).font(.headline)
            Text(item.body).font(.subheadline).foregroundStyle(.secondary).lineLimit(3)
            HStack(spacing: 12) {
                Label("\(item.likes)", systemImage: "hand.thumbsup")
                Label("\(item.views)", systemImage: "eye")
                Spacer()
                Text(item.tags.prefix(2).map { "#\($0)" }.joined(separator: " "))
            }
            .font(.caption).foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
