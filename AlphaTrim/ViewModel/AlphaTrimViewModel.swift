//
//  AlphaTrimViewModel.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Observation
import PhotosUI
import SwiftUI
import UIKit

@MainActor
@Observable
final class AlphaTrimViewModel {
    var originalImage: UIImage?
    var cutoutImage: UIImage?
    var backgroundPhoto: UIImage?
    var exportURL: URL?
    var isProcessing = false
    var isSavingToPhotos = false
    var selectedExportFormat = ExportFormat.png
    var backgroundStyle = ExportBackgroundStyle.transparent
    var solidBackgroundColor = Color(.sRGB, red: 0.12, green: 0.16, blue: 0.22)
    var linearGradientStartColor = Color(
        .sRGB,
        red: 0.0,
        green: 0.48,
        blue: 1.0
    )
    var linearGradientEndColor = Color(.sRGB, red: 0.66, green: 0.18, blue: 1.0)
    var meshTopLeftColor = Color(.sRGB, red: 1.0, green: 0.35, blue: 0.24)
    var meshTopRightColor = Color(.sRGB, red: 0.15, green: 0.55, blue: 1.0)
    var meshBottomLeftColor = Color(.sRGB, red: 1.0, green: 0.82, blue: 0.25)
    var meshBottomRightColor = Color(.sRGB, red: 0.4, green: 0.22, blue: 1.0)
    var overlayItems: [EditorOverlayItem] = []
    var errorMessage: String?
    var successMessage: String?

    var hasOriginalImage: Bool {
        originalImage != nil
    }

    var canSaveSelectedFormatToPhotos: Bool {
        selectedExportFormat.canSaveToPhotos
    }

    var supportedExportFormats: [ExportFormat] {
        ExportFormat.supportedCases
    }

    var meshGradient: MeshGradient {
        MeshGradient(
            width: 2,
            height: 2,
            points: [
                .init(0, 0), .init(1, 0),
                .init(0, 1), .init(1, 1),
            ],
            colors: [
                meshTopLeftColor,
                meshTopRightColor,
                meshBottomLeftColor,
                meshBottomRightColor,
            ],
            background: meshBottomRightColor,
            smoothsColors: true
        )
    }

    func loadAndRemoveBackground(from item: PhotosPickerItem) async {
        isProcessing = true
        errorMessage = nil
        successMessage = nil
        cutoutImage = nil
        exportURL = nil

        do {
            guard
                let pickedImage = try await item.loadTransferable(
                    type: PickedImage.self
                ),
                let image = UIImage(data: pickedImage.data)
            else {
                throw BackgroundRemovalError.imageImportFailed
            }

            originalImage = image

            let result = try BackgroundRemover.removeBackground(
                from: pickedImage.data
            )
            cutoutImage = result
            try refreshExport(for: result)
        } catch {
            errorMessage = error.localizedDescription
        }

        isProcessing = false
    }

    func loadBackgroundPhoto(from item: PhotosPickerItem) async {
        do {
            let image = try await loadUIImage(from: item)
            backgroundPhoto = image
            backgroundStyle = .photo
            refreshExportIfPossible()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadSticker(from item: PhotosPickerItem) async {
        do {
            let image = try await loadUIImage(from: item)
            overlayItems.append(EditorOverlayItem(kind: .image(image)))
            refreshExportIfPossible()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func addTextOverlay(_ text: String) {
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else {
            return
        }

        overlayItems.append(EditorOverlayItem(kind: .text(trimmedText)))
        refreshExportIfPossible()
    }

    func addEmojiOverlay(_ emoji: String) {
        overlayItems.append(EditorOverlayItem(kind: .emoji(emoji)))
        refreshExportIfPossible()
    }

    func addSymbolOverlay(_ systemName: String) {
        overlayItems.append(EditorOverlayItem(kind: .symbol(systemName)))
        refreshExportIfPossible()
    }

    func clearOverlays() {
        overlayItems.removeAll()
        refreshExportIfPossible()
    }

    func refreshExportIfPossible() {
        guard let cutoutImage else {
            return
        }

        do {
            try refreshExport(for: cutoutImage)
            successMessage = nil
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func saveToPhotos() async -> Bool {
        guard let exportURL, selectedExportFormat.canSaveToPhotos else {
            return false
        }

        isSavingToPhotos = true
        errorMessage = nil
        successMessage = nil

        do {
            try await PhotoLibrarySaver.saveImage(at: exportURL)
            successMessage = "editor.savedToPhotos".localizedJSON
            isSavingToPhotos = false
            return true
        } catch {
            errorMessage = error.localizedDescription
        }

        isSavingToPhotos = false
        return false
    }

    private func refreshExport(for image: UIImage) throws {
        let renderedImage = try ExportBackgroundRenderer.render(
            cutoutImage: image,
            backgroundStyle: backgroundStyle,
            backgroundPhoto: backgroundPhoto,
            solidBackgroundColor: solidBackgroundColor,
            linearGradientStartColor: linearGradientStartColor,
            linearGradientEndColor: linearGradientEndColor,
            meshGradient: meshGradient,
            overlays: overlayItems,
            forceOpaqueBackground: !selectedExportFormat.supportsTransparency
        )
        exportURL = try writeForSharing(renderedImage)
    }

    private func writeForSharing(_ image: UIImage) throws -> URL {
        let data = try ImageExportService.data(
            from: image,
            format: selectedExportFormat
        )
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(
                "AlphaTrim-Freigestellt-\(UUID().uuidString)"
            )
            .appendingPathExtension(selectedExportFormat.fileExtension)

        try data.write(to: url, options: .atomic)
        return url
    }

    private func loadUIImage(from item: PhotosPickerItem) async throws
        -> UIImage
    {
        guard
            let pickedImage = try await item.loadTransferable(
                type: PickedImage.self
            ),
            let image = UIImage(data: pickedImage.data)
        else {
            throw BackgroundRemovalError.imageImportFailed
        }

        return image
    }
}
