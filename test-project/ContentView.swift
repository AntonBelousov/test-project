//
//  ContentView.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var coordinator = AppCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            HomeView()
                .navigationTitle("Home")
                .navigationDestination(for: Route.self) {
                    route in
                    switch route {
                    case .titleDetail(let id):
                        TitleDetailStubView(id: id)
                    }
                }
        }
        .environmentObject(coordinator)
    }
}

#Preview {
    ContentView()
}
