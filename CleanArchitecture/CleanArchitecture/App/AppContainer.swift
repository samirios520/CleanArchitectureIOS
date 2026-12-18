//
//  AppContainer.swift
//  CleanArchitecture
//
//  Created by deepmindz_ios  on 18/12/26.
//

import Foundation

/// Composition root: the only place where concrete types are wired to protocols.
final class AppContainer {
    let session = AppSession()

    private let httpClient: HTTPClient = URLSessionHTTPClient()
    private let tokenStorage: TokenStorage = KeychainTokenStorage()

    private lazy var authRepository: AuthRepository =
        AuthRepositoryImpl(client: httpClient, tokenStorage: tokenStorage)
    private lazy var feedRepository: FeedRepository =
        FeedRepositoryImpl(client: httpClient)

    // MARK: Factories
    @MainActor func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(loginUseCase: LoginUseCase(repository: authRepository),
                       session: session)
    }

    @MainActor func makeFeedViewModel() -> FeedViewModel {
        FeedViewModel(fetchFeed: FetchFeedUseCase(repository: feedRepository))
    }

    func logout() {
        authRepository.logout()
        session.user = nil
    }
}
