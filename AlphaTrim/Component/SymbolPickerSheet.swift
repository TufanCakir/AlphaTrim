//
//  SymbolPickerSheet.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct SymbolPickerSheet: View {
    let onSelect: (String) -> Void

    private let symbols = [
        "star.fill", "heart.fill", "bolt.fill", "flame.fill", "sparkles",
        "wand.and.sparkles",
        "checkmark.circle.fill", "xmark.circle.fill", "plus.circle.fill",
        "person.fill", "figure.run", "crown.fill",
        "camera.fill", "photo.fill", "paintbrush.fill", "pencil",
        "gamecontroller.fill", "music.note",
        "tag.fill", "gift.fill", "cart.fill", "bell.fill", "location.fill",
        "paperplane.fill",
    ]
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10),
        count: 6
    )

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(symbols, id: \.self) { symbol in
                        Button {
                            onSelect(symbol)
                        } label: {
                            Image(systemName: symbol)
                                .font(.system(size: 24, weight: .semibold))
                                .frame(width: 46, height: 46)
                                .background(
                                    Color(.secondarySystemGroupedBackground),
                                    in: RoundedRectangle(cornerRadius: 8)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("editor.tool.symbol".localizedJSON)
        }
        .presentationDetents([.height(300), .medium])
    }
}
