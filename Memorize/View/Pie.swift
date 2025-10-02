//
//  Pie.swift
//  Memorize
//
//  Created by Elias Ferreira on 15/07/24.
//

import SwiftUI
import CoreGraphics

struct Pie: Shape {
    var startAngle: Angle
    var endAngle: Angle
    var clockwise = true
    
    init(startAngle: Angle = .zero, endAngle: Angle, clockwise: Bool = true) {
        self.startAngle = startAngle - .degrees(90)
        self.endAngle = endAngle - .degrees(90)
        self.clockwise = !clockwise
    }
    
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        
        let radius = min(rect.width, rect.height) / 2
        
        let start = CGPoint(
            x: center.x + radius * cos(startAngle.radians),
            y: center.y + radius * sin(startAngle.radians)
        )
        
        var path = Path()
        
        path.move(to: center)
        path.addLine(to: start)
        path.addArc(
            center: center,
            radius: radius,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: clockwise
        )
        path.addLine(to: center)
        
        return path
    }
}
