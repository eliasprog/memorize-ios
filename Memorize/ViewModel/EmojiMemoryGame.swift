//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Elias Ferreira on 14/07/24.
//

import SwiftUI

class EmojiMemoryGame: ObservableObject {
    typealias Card = MemoryGame<String>.Card
    
    private static func createMemoryGame() -> MemoryGame<String> {
        let emojis = MemoryGameDataSource.fetchEmojis()
        
        return MemoryGame(numOfPairsOfCards: 10) { index in
            if emojis.indices.contains(index) {
                emojis[index]
            } else {
                "⁉️"
            }
        }
    }
    
    @Published private var model = createMemoryGame()
    
    var cards: Array<Card> {
        model.cards
    }
    
    var color: Color {
        .orange
    }
    
    func score() -> Int {
        model.score
    }
    
    func restartGame() {
        model.restartGame()
    }
    
    func chooseCard(_ card: Card) {
        model.choose(card: card)
    }
}
