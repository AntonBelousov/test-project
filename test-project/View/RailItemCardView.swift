//
//  RailItemCardView.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

struct RailItemCardView: View {
    let item: RailItem

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            RoundedRectangle(cornerRadius: CornerRadiusToken.m)
                .fill(Colors.railItemColor)
                .frame(width: PosterSize.width, height: PosterSize.height)

            Text(item.name)
                .font(.subheadline)
                .lineLimit(2)
                .frame(width: PosterSize.width, alignment: .leading)
        }
        .contentShape(Rectangle())
        .accessibilityLabel(Text(item.name))
    }
}
