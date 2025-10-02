//
//  Cardify.swift
//  Memorize
//
//  Created by Elias Ferreira on 15/07/24.
//

import SwiftUI

struct Cardify: ViewModifier, Animatable {
    var isFaceUp: Bool {
        rotation < 90
    }
    
    var rotation: Double
    
    var animatableData: Double {
        get { rotation }
        set { rotation = newValue }
    }
    
    init(isFaceUp: Bool) {
        self.rotation = isFaceUp ? 0 : 180
    }
    
    func body(content: Content) -> some View {
        let base = RoundedRectangle(cornerRadius: Constants.cornerRadius)
        
        ZStack {
            base.strokeBorder(lineWidth: Constants.lineWidth)
                .background(base.foregroundColor(.white))
                .overlay(content)
                .opacity(isFaceUp ? 1 : 0)
            
            base.fill()
                .opacity(isFaceUp ? 0 : 1)
        }
        .rotation3DEffect(
            .degrees(rotation), axis: (x: 0, y: 1, z: 0)
        )
    }
}

extension View {
    func cardify(isFaceUp: Bool) -> some View {
        modifier(Cardify(isFaceUp: isFaceUp))
    }
}
