//
//  EditorToolboxView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import PhotosUI
import SwiftUI

struct EditorToolboxView: View {
    private enum ActiveSheet: Identifiable {
        case text
        case emoji
        case symbol

        var id: Int {
            switch self {
            case .text: 0
            case .emoji: 1
            case .symbol: 2
            }
        }
    }

    @Bindable var viewModel: AlphaTrimViewModel
    @Binding var backgroundPhotoItem: PhotosPickerItem?
    @Binding var stickerItem: PhotosPickerItem?
    @State private var activeSheet: ActiveSheet?
    @State private var textInput = "AlphaTrim"

    private let rows = [GridItem(.fixed(50))]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: rows, spacing: 8) {
                    EditorToolButton(
                        title: "editor.tool.text".localizedJSON,
                        systemImage: "textformat"
                    ) {
                        activeSheet = .text
                    }

                    EditorToolButton(
                        title: "editor.tool.emoji".localizedJSON,
                        systemImage: "face.smiling"
                    ) {
                        activeSheet = .emoji
                    }

                    EditorToolButton(
                        title: "editor.tool.symbol".localizedJSON,
                        systemImage: "star"
                    ) {
                        activeSheet = .symbol
                    }

                    PhotosPicker(
                        selection: $stickerItem,
                        matching: .images,
                        preferredItemEncoding: .current
                    ) {
                        EditorToolTile(
                            title: "editor.tool.sticker".localizedJSON,
                            systemImage: "photo.on.rectangle"
                        )
                    }
                    .buttonStyle(.plain)

                    PhotosPicker(
                        selection: $backgroundPhotoItem,
                        matching: .images,
                        preferredItemEncoding: .current
                    ) {
                        EditorToolTile(
                            title: "editor.tool.backgroundPhoto".localizedJSON,
                            systemImage: "photo.fill"
                        )
                    }
                    .buttonStyle(.plain)

                    EditorToolButton(
                        title: "editor.tool.clear".localizedJSON,
                        systemImage: "trash"
                    ) {
                        viewModel.clearOverlays()
                    }
                }
                .padding(.vertical, 1)
            }
        }
        .padding(10)
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color.secondary.opacity(0.18))
        }
        .sheet(item: $activeSheet) { sheet in
            switch sheet {
            case .text:
                TextOverlaySheet(text: $textInput) {
                    viewModel.addTextOverlay(textInput)
                    activeSheet = nil
                }
            case .emoji:
                EmojiPickerSheet { emoji in
                    viewModel.addEmojiOverlay(emoji)
                    activeSheet = nil
                }
            case .symbol:
                SymbolPickerSheet { symbol in
                    viewModel.addSymbolOverlay(symbol)
                    activeSheet = nil
                }
            }
        }
    }
}

#Preview {
    AlphaTrimView()
}
