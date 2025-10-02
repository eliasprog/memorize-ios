//
//  CardView.swift
//  Memorize
//
//  Created by Elias Ferreira on 14/07/24.
//

import SwiftUI

struct CardView: View {
    typealias Card = MemoryGame<String>.Card
    
    var card: Card
    
    init(_ card: Card) {
        self.card = card
    }
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1/20)) { timeline in
            if card.isFaceUp || !card.isMatched {
                Pie(endAngle: .degrees(card.bonusPercentRemaining * 360))
                    .opacity(Constants.Pie.opacity)
                    .overlay{
                        CardViewContent(card: card)
                            .padding(Constants.Pie.padding)
                    }
                    .padding(Constants.inset)
                    .cardify(isFaceUp: card.isFaceUp)
                    .transition(.scale)
            } else {
                Color.clear
            }
        }
    }
}

extension Animation {
    static func spin(duration: TimeInterval) -> Animation {
        .linear(duration: duration).repeatForever(autoreverses: false)
    }
}

struct CardView_Previews: PreviewProvider {
    typealias Card = MemoryGame<String>.Card
    
    static var previews: some View {
        VStack{
            CardView(Card(id: UUID(), content: "X"))
                .aspectRatio(2/3, contentMode: .fit)
            CardView(Card(id: UUID(), content: "🕷️", isFaceUp: true))
                .aspectRatio(2/3, contentMode: .fit)
        }
        .padding()
        .foregroundColor(.orange)
    }
}
