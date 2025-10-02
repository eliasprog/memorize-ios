//
//  CardGridView.swift
//  Memorize
//
//  Created by Elias Ferreira on 14/07/24.
//

import SwiftUI

struct CardGridView: View {
    typealias Card = MemoryGame<String>.Card
    
    @State var lastScoreChange = (0, causedByCardId: "")
    
    var cards: [Card]
    var color: Color
    var score: () -> Int
    var isDealt: (_ card: Card) -> Bool
    var action: (Card) -> Void
    
    var dealingNamespace: Namespace.ID
    
    init(_ cards: [Card],
         color: Color = .black,
         namespace: Namespace.ID,
         score: @escaping () -> Int,
         isDealt: @escaping (_ card: Card) -> Bool,
         action: @escaping (Card) -> Void) {
        self.cards = cards
        self.color = color
        self.dealingNamespace = namespace
        self.score = score
        self.isDealt = isDealt
        self.action = action
    }
    
    var body: some View {
        AspectVGrid(cards, aspectRatio: 2/3) { card in
            if isDealt(card) {
                CardView(card)
                    .matchedGeometryEffect(id: card.id, in: dealingNamespace)
                    .transition(.asymmetric(insertion: .identity, removal: .identity))
                    .padding(4)
                    .zIndex(scoreChange(causedBy: card) != 0 ? 100 : 0)
                    .overlay(FlyingNumber(number: scoreChange(causedBy: card)))
                    .onTapGesture {
                        choose(card)
                    }
            }
        }
        .foregroundColor(color)
    }
    
    
    
    private func choose(_ card: Card) {
        withAnimation {
            let scoreBeforeChoosing = score()
            action(card)
            let scoreChange = score() - scoreBeforeChoosing
            lastScoreChange = (scoreChange, causedByCardId: card.id.uuidString)
        }
    }
    
    private func scoreChange(causedBy card: Card) -> Int {
        let (amount, id) = lastScoreChange
        return card.id.uuidString == id ? amount : 0
    }
}
