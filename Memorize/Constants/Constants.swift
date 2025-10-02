//
//  Constants.swift
//  Memorize
//
//  Created by Elias Ferreira on 15/07/24.
//

import Foundation

struct Constants {
    static let cornerRadius: CGFloat = 12
    static let lineWidth: CGFloat = 2
    static let inset: CGFloat = 5
    
    struct FontSize {
        static let largest: CGFloat = 200
        static let smallest: CGFloat = 10
        static let scaleFactor = smallest / largest
    }
    
    struct Pie {
        static let opacity: CGFloat = 0.4
        static let padding: CGFloat = 10
    }
    
    struct Controls {
        static let restartButton = "Restart"
        static let scoreLabel = "Score"
    }
}
