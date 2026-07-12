//
//  PhotoLibrarySaver.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation
import Photos

enum PhotoLibrarySaver {
    static func saveImage(at url: URL) async throws {
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)

        guard status == .authorized || status == .limited else {
            throw BackgroundRemovalError.photoLibraryAccessDenied
        }

        try await withCheckedThrowingContinuation {
            (continuation: CheckedContinuation<Void, Error>) in
            PHPhotoLibrary.shared().performChanges {
                PHAssetChangeRequest.creationRequestForAssetFromImage(
                    atFileURL: url
                )
            } completionHandler: { success, error in
                if let error {
                    continuation.resume(throwing: error)
                } else if success {
                    continuation.resume()
                } else {
                    continuation.resume(
                        throwing: BackgroundRemovalError.photoSaveFailed
                    )
                }
            }
        }
    }
}
