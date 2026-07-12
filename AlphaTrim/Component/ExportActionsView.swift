//
//  ExportActionsView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import PhotosUI
import StoreKit
import SwiftUI

struct ExportActionsView: View {
    @Bindable var viewModel: AlphaTrimViewModel
    @Binding var selectedItem: PhotosPickerItem?
    let onSuccessfulPhotoSave: () -> Bool
    @Environment(\.requestReview) private var requestReview

    var body: some View {
        let chooseImageTitle =
            viewModel.hasOriginalImage
            ? "editor.chooseAnotherImage".localizedJSON
            : "editor.chooseImage".localizedJSON

        VStack(spacing: 12) {
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                preferredItemEncoding: .current
            ) {
                Label(chooseImageTitle, systemImage: "photo")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(viewModel.isProcessing)

            if let exportURL = viewModel.exportURL {
                ShareLink(item: exportURL) {
                    Label(
                        "editor.shareFile".localizedJSON,
                        systemImage: "square.and.arrow.up"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)

                if viewModel.canSaveSelectedFormatToPhotos {
                    Button {
                        Task {
                            let didSave = await viewModel.saveToPhotos()
                            if didSave, onSuccessfulPhotoSave() {
                                requestReview()
                            }
                        }
                    } label: {
                        Label(
                            viewModel.isSavingToPhotos
                                ? "editor.savingToPhotos".localizedJSON
                                : "editor.saveToPhotos".localizedJSON,
                            systemImage: "photo.badge.arrow.down"
                        )
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)
                    .disabled(viewModel.isSavingToPhotos)
                }
            }
        }
    }
}
