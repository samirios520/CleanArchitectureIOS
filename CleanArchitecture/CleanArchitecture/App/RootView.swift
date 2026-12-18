//
//  RootView.swift
//  CleanArchitecture
//
//  Created by deepmindz_ios  on 18/12/26.
//

import Foundation
import SwiftUI
import Combine
/// Holds the logged-in user. Observed by RootView to switch screens.
final class AppSession: ObservableObject {
    @Published var user: User?
}

struct RootView: View {
    let container: AppContainer
    @ObservedObject private var session: AppSession

    init(container: AppContainer) {
        self.container = container
        self.session = container.session
    }

    var body: some View {
        if let user = session.user {
            FeedView(viewModel: container.makeFeedViewModel(),
                     user: user,
                     onLogout: container.logout)
        } else {
            LoginView(viewModel: container.makeLoginViewModel())
        }
    }
}
