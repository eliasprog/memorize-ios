//
//  MemoryGameDataSource.swift
//  Memorize
//
//  Created by Elias Ferreira on 15/07/24.
//

import Foundation

struct MemoryGameDataSource {
    private static let emojis = [
        "👻", "🎃", "🕷️", "😈",
        "💀", "🕸️", "🧙", "🙀",
        "👹", "😱", "☠️", "🍭"
    ]
    
    static func fetchEmojis() -> [String] {
        emojis
    }
}
