//
//  CardViewContent.swift
//  Memorize
//
//  Created by Elias Ferreira on 16/07/24.
//

import SwiftUI

struct CardViewContent: View {
    var card: MemoryGame<String>.Card
    
    var body: some View {
        Text(card.content)
            .font(.system(size: Constants.FontSize.largest))
            .minimumScaleFactor(Constants.FontSize.scaleFactor)
            .multilineTextAlignment(.center)
            .aspectRatio(1, contentMode: .fit)
            .rotationEffect(.degrees(card.isMatched ? 360 : 0))
            .animation(
                .spin(duration: 1),
                value: card.isMatched
            )
    }
}
