//
//  Models.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import Foundation

struct RailBundle: Decodable, Identifiable {
    let id: String
    let title: String
    let items: [RailItem]
}

struct RailItem: Decodable, Identifiable {
    let id: String
    let name: String
    let image: String
}
