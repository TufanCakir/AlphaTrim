//
//  BackgroundRemovalError.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

enum BackgroundRemovalError: LocalizedError {
    case imageImportFailed
    case noForegroundDetected
    case renderingFailed
    case pngExportFailed
    case exportFailed
    case photoLibraryAccessDenied
    case photoSaveFailed

    var errorDescription: String? {
        switch self {
        case .imageImportFailed:
            LocalizationService.shared.text("error.imageImportFailed")
        case .noForegroundDetected:
            LocalizationService.shared.text("error.noForegroundDetected")
        case .renderingFailed:
            LocalizationService.shared.text("error.renderingFailed")
        case .pngExportFailed:
            LocalizationService.shared.text("error.pngExportFailed")
        case .exportFailed:
            LocalizationService.shared.text("error.exportFailed")
        case .photoLibraryAccessDenied:
            LocalizationService.shared.text("error.photoLibraryAccessDenied")
        case .photoSaveFailed:
            LocalizationService.shared.text("error.photoSaveFailed")
        }
    }
}
