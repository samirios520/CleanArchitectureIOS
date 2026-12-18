//
//  CleanArchitectureApp.swift
//  CleanArchitecture
//
//  Created by deepmindz_ios  on 18/12/26.
//

import SwiftUI

@main
struct CleanArchitectureApp: App {
    private let container = AppContainer()
    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
