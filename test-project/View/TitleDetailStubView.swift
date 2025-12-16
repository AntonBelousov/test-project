//
//  RailView.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

struct TitleDetailStubView: View {
    let id: String

    var body: some View {
        VStack(spacing: Spacing.m) {
            Text("Title Detail")
                .font(.title2)

            Text("id: \(id)")
                .font(.body)
                .opacity(0.85)
        }
        .padding(Spacing.l)
        .navigationTitle("Title Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}
