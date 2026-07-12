//
//  CheckerboardView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct CheckerboardView: View {
    private let squareSize: CGFloat = 18

    var body: some View {
        Canvas { context, size in
            let light = Color(.systemBackground)
            let dark = Color(.systemGray5)
            let columns = Int(size.width / squareSize) + 1
            let rows = Int(size.height / squareSize) + 1

            for row in 0..<rows {
                for column in 0..<columns {
                    let color = (row + column).isMultiple(of: 2) ? light : dark
                    let rect = CGRect(
                        x: CGFloat(column) * squareSize,
                        y: CGFloat(row) * squareSize,
                        width: squareSize,
                        height: squareSize
                    )
                    context.fill(Path(rect), with: .color(color))
                }
            }
        }
    }
}
