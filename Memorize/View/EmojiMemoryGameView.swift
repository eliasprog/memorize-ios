//
//  ContentView.swift
//  Memorize
//
//  Created by Elias Ferreira on 13/07/24.
//

import SwiftUI



struct EmojiMemoryGameView: View {
    typealias Card = MemoryGame<String>.Card
    
    @ObservedObject var viewModel: EmojiMemoryGame
    
    @State var dealt = Set<Card.ID>()
    
    @Namespace private var dealingNamespace
    
    var body: some View {
        VStack {
            CardGridView(
                viewModel.cards,
                color: viewModel.color,
                namespace: dealingNamespace,
                score: viewModel.score,
                isDealt: isDealt
            ) { card in
                viewModel.chooseCard(card)
            }
            
            ControlsView(deck: deck, score: viewModel.score()) {
                withAnimation {
                    viewModel.restartGame()
                }
            }
        }
        .padding()
    }
    
    private var deck: some View {
        ZStack {
            ForEach(undealtCards) { card in
                CardView(card)
                    .matchedGeometryEffect(id: card.id, in: dealingNamespace)
                    .transition(.asymmetric(insertion: .identity, removal: .identity))
            }
        }
        .frame(width: deckWidth, height: deckWidth / (2/3))
        .onTapGesture {
            deal()
        }
        .foregroundColor(viewModel.color)
    }
    
    private func deal() {
        var delay: TimeInterval = 0
        for card in viewModel.cards {
            withAnimation(.easeInOut(duration: 0.3).delay(delay)) {
                _ = dealt.insert(card.id)
            }
            delay += 0.05
        }
    }
    
    private let deckWidth: CGFloat = 50
    
    private func isDealt(_ card: Card) -> Bool {
        dealt.contains(card.id)
    }
    
    private var undealtCards: [Card] {
        viewModel.cards.filter { !isDealt($0) }
    }
}

#Preview {
    EmojiMemoryGameView(viewModel: EmojiMemoryGame())
}
