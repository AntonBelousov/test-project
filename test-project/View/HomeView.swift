//
//  HomeView.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var coordinator: AppCoordinator

    @State private var railBundle: RailBundle?
    @State private var errorMessage: String?

    var loader = DemoModeLoader.shared
    
    var body: some View {
        Group {
            if let railBundle {
                RailView(railBundle: railBundle, onTapItem: handleTap(itemId:))
            } else if let errorMessage {
                VStack(spacing: Spacing.m) {
                    Text("Failed to load demo data")
                        .font(.headline)

                    Text(errorMessage)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .opacity(0.8)
                        .padding(.horizontal, Spacing.l)
                }
                .padding(Spacing.l)
            } else {
                ProgressView("Loading demo data…")
                    .padding(Spacing.l)
            }
        }
        .task {
            await loadDemoDataIfNeeded()
        }
    }

    private func handleTap(itemId: String) {
        coordinator.go(.titleDetail(id: itemId))
    }

    @MainActor
    private func loadDemoDataIfNeeded() async {
        if railBundle != nil {
            return
        }

        do {
            railBundle = try loader.loadHomeRail()
        }
        catch {
            errorMessage = String(describing: error)
        }
    }
}
