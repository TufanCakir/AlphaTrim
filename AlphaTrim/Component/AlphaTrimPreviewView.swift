//
//  AlphaTrimPreviewView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct AlphaTrimPreviewView: View {
    @Bindable var viewModel: AlphaTrimViewModel

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                ExportPreviewBackgroundView(viewModel: viewModel)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                if let cutoutImage = viewModel.cutoutImage {
                    Image(uiImage: cutoutImage)
                        .resizable()
                        .scaledToFit()
                        .padding(16)
                } else if let originalImage = viewModel.originalImage {
                    Image(uiImage: originalImage)
                        .resizable()
                        .scaledToFit()
                        .padding(16)
                        .opacity(viewModel.isProcessing ? 0.45 : 1)
                } else {
                    ContentUnavailableView(
                        "editor.empty.title".localizedJSON,
                        systemImage: "photo.badge.plus",
                        description: Text(
                            "editor.empty.description".localizedJSON
                        )
                    )
                    .padding()
                }

                EditorOverlayLayerView(items: viewModel.overlayItems)

                if viewModel.isProcessing {
                    ProgressView("editor.processing".localizedJSON)
                        .padding(16)
                        .background(
                            .regularMaterial,
                            in: RoundedRectangle(cornerRadius: 8)
                        )
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 430)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(Color.secondary.opacity(0.18))
            }

            if let errorMessage = viewModel.errorMessage {
                Label(errorMessage, systemImage: "exclamationmark.triangle")
                    .font(.callout)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            if let successMessage = viewModel.successMessage {
                Label(successMessage, systemImage: "checkmark.circle")
                    .font(.callout)
                    .foregroundStyle(.green)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}
