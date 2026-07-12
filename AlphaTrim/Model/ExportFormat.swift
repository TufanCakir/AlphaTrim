//
//  ExportFormat.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import ImageIO
import UniformTypeIdentifiers

enum ExportFormat: String, CaseIterable, Identifiable {
    case png
    case jpeg
    case heic
    case webp
    case pdf

    var id: String { rawValue }

    var title: String { rawValue.uppercased() }

    var fileExtension: String {
        switch self {
        case .jpeg:
            "jpg"
        default:
            rawValue
        }
    }

    var typeIdentifier: String {
        switch self {
        case .png:
            UTType.png.identifier
        case .jpeg:
            UTType.jpeg.identifier
        case .heic:
            UTType.heic.identifier
        case .webp:
            UTType.webP.identifier
        case .pdf:
            UTType.pdf.identifier
        }
    }

    var supportsTransparency: Bool {
        switch self {
        case .png, .pdf:
            true
        case .jpeg, .heic, .webp:
            false
        }
    }

    var canSaveToPhotos: Bool {
        self != .pdf
    }

    static var supportedCases: [ExportFormat] {
        let supportedTypeIdentifiers =
            CGImageDestinationCopyTypeIdentifiers() as? [String] ?? []
        return allCases.filter { format in
            format == .pdf
                || supportedTypeIdentifiers.contains(format.typeIdentifier)
        }
    }
}
