//
//  DemoModeLoader.swift
//  test-project
//
//  Created by Anton Belousov on 16.12.2025.
//

import Foundation

class DemoModeLoader {
    static let shared = DemoModeLoader()
    
    func loadHomeRail() throws -> RailBundle {
        let data = Data(Self.homeRailJSON.utf8)
        let decoder = JSONDecoder()
        return try decoder.decode(RailBundle.self, from: data)
    }

    private static let homeRailJSON: String =
    """
    {
      "id": "home_electric_nights",
      "title": "Electric Nights",
      "items": [
        { "id": "tron-legacy", "name": "Tron Legacy", "image": "tron.jpg" },
        { "id": "blade-runner-2049", "name": "Blade Runner 2049", "image": "blade.jpg" },
        { "id": "drive-2011", "name": "Drive", "image": "drive.jpg" }
      ]
    }
    """
}
