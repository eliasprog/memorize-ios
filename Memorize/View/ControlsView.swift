//
//  ControlsView.swift
//  Memorize
//
//  Created by Elias Ferreira on 14/07/24.
//

import SwiftUI

struct ControlsView<Deck: View>: View {
    var deck: Deck
    var score: Int
    var action: () -> Void
    
    var body: some View {
        HStack {
            Spacer()
            Text("\(Constants.Controls.scoreLabel): \(score)")
                .animation(nil)
            Spacer()
            deck
            Spacer()
            Button(Constants.Controls.restartButton, action: action)
            Spacer()
        }
        .font(.title2)
    }
}
