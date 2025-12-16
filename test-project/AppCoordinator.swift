//
//  AppCoordinator.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

enum Route: Hashable {
    case titleDetail(id: String)
}

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var path: [Route] = []

    func go(_ route: Route) {
        path.append(route)
    }

    func pop() {
        _ = path.popLast()
    }

    func popToRoot() {
        path.removeAll()
    }
}
