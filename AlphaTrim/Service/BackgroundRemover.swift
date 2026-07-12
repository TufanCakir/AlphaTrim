//
//  BackgroundRemover.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import CoreImage
import UIKit
import Vision

enum BackgroundRemover {
    static func removeBackground(from imageData: Data) throws -> UIImage {
        guard let sourceImage = UIImage(data: imageData) else {
            throw BackgroundRemovalError.imageImportFailed
        }

        let requestHandler = VNImageRequestHandler(
            data: imageData,
            orientation: CGImagePropertyOrientation(
                sourceImage.imageOrientation
            )
        )
        let request = VNGenerateForegroundInstanceMaskRequest()

        try requestHandler.perform([request])

        guard let observation = request.results?.first else {
            throw BackgroundRemovalError.noForegroundDetected
        }

        let pixelBuffer = try observation.generateMaskedImage(
            ofInstances: observation.allInstances,
            from: requestHandler,
            croppedToInstancesExtent: false
        )

        let ciImage = CIImage(cvPixelBuffer: pixelBuffer)
        let context = CIContext()

        guard let cgImage = context.createCGImage(ciImage, from: ciImage.extent)
        else {
            throw BackgroundRemovalError.renderingFailed
        }

        return UIImage(
            cgImage: cgImage,
            scale: sourceImage.scale,
            orientation: .up
        )
    }
}

extension CGImagePropertyOrientation {
    init(_ orientation: UIImage.Orientation) {
        switch orientation {
        case .up:
            self = .up
        case .upMirrored:
            self = .upMirrored
        case .down:
            self = .down
        case .downMirrored:
            self = .downMirrored
        case .left:
            self = .left
        case .leftMirrored:
            self = .leftMirrored
        case .right:
            self = .right
        case .rightMirrored:
            self = .rightMirrored
        @unknown default:
            self = .up
        }
    }
}
