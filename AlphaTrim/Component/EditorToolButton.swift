//
//  EditorToolButton.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct EditorToolButton: View {
    let title: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            EditorToolTile(title: title, systemImage: systemImage)
        }
        .buttonStyle(.plain)
    }
}

struct EditorToolTile: View {
    let title: String
    let systemImage: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: systemImage)
                .font(.system(size: 17, weight: .semibold))
                .frame(width: 22, height: 22)
            Text(title)
                .font(.caption2)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .foregroundStyle(.tint)
        .frame(width: 62, height: 48)
        .background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 8)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color.secondary.opacity(0.14))
        }
        .contentShape(RoundedRectangle(cornerRadius: 8))
    }
}
