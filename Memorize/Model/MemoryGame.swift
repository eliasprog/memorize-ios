//
//  MemoryGame.swift
//  Memorize
//
//  Created by Elias Ferreira on 13/07/24.
//

import Foundation

struct MemoryGame<CardContent> where CardContent: Equatable {
    private(set) var cards: Array<Card>
    private(set) var score: Int
    
    private var onlyOneFaceUpIndex: Int? {
        get {
            cards.indices.filter { index in
                cards[index].isFaceUp
            }.only
        }
        
        set {
            cards.indices.forEach { index in
                cards[index].isFaceUp = index == newValue
            }
        }
        
    }
    
    init(numOfPairsOfCards: Int, cardContentFactory: (Int) -> CardContent) {
        cards = []
        score = 0
        
        for index in 0..<max(2, numOfPairsOfCards) {
            cards.append(Card(id: UUID(), content: cardContentFactory(index)))
            cards.append(Card(id: UUID(), content: cardContentFactory(index)))
        }
        
        cards.shuffle()
    }
    
    mutating func restartGame() {
        cards.indices.forEach { index in
            cards[index].isFaceUp = false
            cards[index].isMatched = false
            cards[index].hasBeenSeen = false
        }
        
        onlyOneFaceUpIndex = nil
        score = 0
        
        cards.shuffle()
    }
    
    mutating func choose(card: Card) {
        if let choosedIndex = cards.firstIndex(where: {$0.id == card.id}),
           !cards[choosedIndex].isFaceUp,
           !cards[choosedIndex].isMatched {
            
            if let potentialMatchIndex = onlyOneFaceUpIndex {
                if cards[potentialMatchIndex].content == cards[choosedIndex].content {
                    cards[potentialMatchIndex].isMatched = true
                    cards[choosedIndex].isMatched = true
                    increaseScore(for: [choosedIndex, potentialMatchIndex])
                } else {
                    decreaseScore(for: [choosedIndex, potentialMatchIndex])
                }
            } else {
                onlyOneFaceUpIndex = choosedIndex
            }
            
            cards[choosedIndex].isFaceUp = true
        }
    }
    
    mutating private func increaseScore(for indices: [Int]) {
        score += 2
        indices.forEach { index in
            score += cards[index].bonus
        }
    }
    
    mutating private func decreaseScore(for indices: [Int]) {
        indices.forEach { index in
            if cards[index].hasBeenSeen {
                score -= 1
            }
        }
    }
    
    // MARK: - Card
    
    struct Card: Equatable, Identifiable, CustomDebugStringConvertible {
        var id: UUID
        let content: CardContent
        var hasBeenSeen = false
        var isFaceUp = false {
            didSet {
                if isFaceUp {
                    startUsingBonusTime()
                } else {
                    stopUsingBonusTime()
                }
                
                if oldValue && !isFaceUp {
                    hasBeenSeen = true
                }
            }
        }
        var isMatched = false {
            didSet {
                if isMatched {
                    stopUsingBonusTime()
                }
            }
        }
        
        // MARK: - Bonus
        
        private mutating func startUsingBonusTime() {
            if isFaceUp && !isMatched && bonusPercentRemaining > 0, lastFaceUpDate == nil {
                lastFaceUpDate = Date()
            }
        }
        
        private mutating func stopUsingBonusTime() {
            pastFaceUpTime = faceUpTime
            lastFaceUpDate = nil
        }
        
        var bonus: Int {
            Int(bonusTimeLimit * bonusPercentRemaining)
        }
        
        var bonusPercentRemaining: Double {
            bonusTimeLimit > 0 ? max(0, bonusTimeLimit - faceUpTime) / bonusTimeLimit : 0
        }
        
        var faceUpTime: TimeInterval {
            if let lastFaceUpDate {
                return pastFaceUpTime + Date().timeIntervalSince(lastFaceUpDate)
            } else {
                return pastFaceUpTime
            }
        }
        
        var bonusTimeLimit: TimeInterval = 6
        
        var lastFaceUpDate: Date?
        
        var pastFaceUpTime: TimeInterval = 0
        
        var debugDescription: String {
            "\(id): \(content) \(isFaceUp ? "up" : "down") \(isMatched ? "mached" : "")"
        }
    }
}

extension Array {
    var only: Element? {
        count == 1 ? first : nil
    }
}
