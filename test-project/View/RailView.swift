//
//  RailView.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import SwiftUI

struct RailView: View {
    let railBundle: RailBundle
    let onTapItem: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(railBundle.title)
                .font(.headline)
                .padding(.horizontal, Spacing.m)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: Spacing.m) {
                    ForEach(railBundle.items) { item in
                        RailItemCardView(item: item)
                            .onTapGesture {
                                onTapItem(item.id)
                            }
                    }
                }
                .padding(.horizontal, Spacing.m)
            }
        }
    }
}
