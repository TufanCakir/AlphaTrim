//
//  EditorOverlayLayerView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct EditorOverlayLayerView: View {
    let items: [EditorOverlayItem]

    var body: some View {
        GeometryReader { proxy in
            ForEach(items) { item in
                overlayView(for: item)
                    .position(
                        x: proxy.size.width * item.position.x,
                        y: proxy.size.height * item.position.y
                    )
            }
        }
        .allowsHitTesting(false)
    }

    @ViewBuilder
    private func overlayView(for item: EditorOverlayItem) -> some View {
        switch item.kind {
        case .text(let value):
            Text(value)
                .font(.system(size: 46 * item.scale, weight: .bold))
                .foregroundStyle(item.color)
                .shadow(radius: 2)
        case .emoji(let value):
            Text(value)
                .font(.system(size: 56 * item.scale))
                .shadow(radius: 2)
        case .symbol(let systemName):
            Image(systemName: systemName)
                .font(.system(size: 58 * item.scale, weight: .semibold))
                .foregroundStyle(item.color)
                .shadow(radius: 2)
        case .image(let image):
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(width: 120 * item.scale, height: 120 * item.scale)
        }
    }
}
