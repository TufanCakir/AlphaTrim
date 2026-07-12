//
//  EmojiPickerSheet.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct EmojiPickerSheet: View {
    let onSelect: (String) -> Void

    private let emojis = [
        "✨", "🔥", "❤️", "⭐️", "✅", "💎", "🚀", "🎯",
        "😊", "😂", "😍", "😎", "🤩", "😇", "🥳", "🙌",
        "🌈", "☀️", "🌙", "⚡️", "🍀", "🌸", "🎨", "🏆",
    ]
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10),
        count: 6
    )

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(emojis, id: \.self) { emoji in
                        Button {
                            onSelect(emoji)
                        } label: {
                            Text(emoji)
                                .font(.system(size: 30))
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
            .navigationTitle("editor.tool.emoji".localizedJSON)
        }
        .presentationDetents([.height(300), .medium])
    }
}
