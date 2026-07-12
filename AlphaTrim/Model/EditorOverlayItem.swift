//
//  EditorOverlayItem.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI
import UIKit

struct EditorOverlayItem: Identifiable, Equatable {
    enum Kind: Equatable {
        case text(String)
        case emoji(String)
        case symbol(String)
        case image(UIImage)

        static func == (lhs: Kind, rhs: Kind) -> Bool {
            switch (lhs, rhs) {
            case (.text(let lhsValue), .text(let rhsValue)):
                lhsValue == rhsValue
            case (.emoji(let lhsValue), .emoji(let rhsValue)):
                lhsValue == rhsValue
            case (.symbol(let lhsValue), .symbol(let rhsValue)):
                lhsValue == rhsValue
            case (.image, .image):
                false
            default:
                false
            }
        }
    }

    let id = UUID()
    var kind: Kind
    var position = CGPoint(x: 0.5, y: 0.5)
    var scale: CGFloat = 1
    var color = Color.white
}
