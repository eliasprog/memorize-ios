//
//  GridHelper.swift
//  Memorize
//
//  Created by Elias Ferreira on 15/07/24.
//

import Foundation

class GridHelper {
    static func gridItemWidthThatFits(
        count: Int,
        columnCount: Int,
        size: CGSize,
        atAspectRatio aspectRatio: CGFloat
    ) -> CGFloat {
        let count = CGFloat(count)
        var columnCount = CGFloat(columnCount)
        
        repeat {
            let width = size.width / columnCount
            let height = width / aspectRatio
            
            let rowCount = (count / columnCount).rounded(.up)
            if rowCount * height < size.height {
                return (size.width / columnCount).rounded(.down)
            }
            
            columnCount += 1
        } while columnCount < count
        
        return min(size.width / count , size.height * aspectRatio).rounded(.down)
    }
}
