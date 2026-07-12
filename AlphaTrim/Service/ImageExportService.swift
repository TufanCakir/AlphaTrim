//
//  ImageExportService.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import ImageIO
import UIKit
import UniformTypeIdentifiers

enum ImageExportService {
    static func data(from image: UIImage, format: ExportFormat) throws -> Data {
        switch format {
        case .pdf:
            return pdfData(from: image)
        case .png, .jpeg, .heic, .webp:
            guard let data = encodedImageData(from: image, format: format)
            else {
                throw BackgroundRemovalError.exportFailed
            }
            return data
        }
    }

    private static func encodedImageData(
        from image: UIImage,
        format: ExportFormat
    ) -> Data? {
        guard let cgImage = image.cgImage else {
            return format == .png
                ? image.pngData() : image.jpegData(compressionQuality: 0.92)
        }

        let data = NSMutableData()
        guard
            let destination = CGImageDestinationCreateWithData(
                data,
                format.typeIdentifier as CFString,
                1,
                nil
            )
        else {
            return nil
        }

        let options: [CFString: Any] = [
            kCGImageDestinationLossyCompressionQuality: 0.92
        ]
        CGImageDestinationAddImage(
            destination,
            cgImage,
            options as CFDictionary
        )

        guard CGImageDestinationFinalize(destination) else {
            return nil
        }

        return data as Data
    }

    private static func pdfData(from image: UIImage) -> Data {
        let bounds = CGRect(origin: .zero, size: image.size)
        let renderer = UIGraphicsPDFRenderer(bounds: bounds)

        return renderer.pdfData { context in
            context.beginPage()
            image.draw(in: bounds)
        }
    }
}
