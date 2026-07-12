//
//  TextOverlaySheet.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct TextOverlaySheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var text: String
    let onAdd: () -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField("editor.text.placeholder".localizedJSON, text: $text)
            }
            .navigationTitle("editor.tool.text".localizedJSON)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("common.cancel".localizedJSON) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("common.add".localizedJSON) {
                        onAdd()
                    }
                }
            }
        }
        .presentationDetents([.height(180)])
    }
}
