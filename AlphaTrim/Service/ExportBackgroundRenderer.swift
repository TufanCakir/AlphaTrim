//
//  ExportBackgroundRenderer.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI
import UIKit

@MainActor
enum ExportBackgroundRenderer {
    static func render(
        cutoutImage: UIImage,
        backgroundStyle: ExportBackgroundStyle,
        backgroundPhoto: UIImage?,
        solidBackgroundColor: Color,
        linearGradientStartColor: Color,
        linearGradientEndColor: Color,
        meshGradient: MeshGradient,
        overlays: [EditorOverlayItem],
        forceOpaqueBackground: Bool
    ) throws -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = cutoutImage.scale
        format.opaque = forceOpaqueBackground || backgroundStyle != .transparent
        let renderScale = format.scale

        let renderer = UIGraphicsImageRenderer(
            size: cutoutImage.size,
            format: format
        )
        return renderer.image { context in
            let bounds = CGRect(origin: .zero, size: cutoutImage.size)

            drawBackground(
                in: bounds,
                context: context,
                backgroundStyle: backgroundStyle,
                backgroundPhoto: backgroundPhoto,
                solidBackgroundColor: solidBackgroundColor,
                linearGradientStartColor: linearGradientStartColor,
                linearGradientEndColor: linearGradientEndColor,
                meshGradient: meshGradient,
                renderScale: renderScale,
                forceOpaqueBackground: forceOpaqueBackground
            )

            cutoutImage.draw(in: bounds)
            drawOverlays(overlays, in: bounds)
        }
    }

    private static func drawBackground(
        in bounds: CGRect,
        context: UIGraphicsImageRendererContext,
        backgroundStyle: ExportBackgroundStyle,
        backgroundPhoto: UIImage?,
        solidBackgroundColor: Color,
        linearGradientStartColor: Color,
        linearGradientEndColor: Color,
        meshGradient: MeshGradient,
        renderScale: CGFloat,
        forceOpaqueBackground: Bool
    ) {
        switch backgroundStyle {
        case .transparent:
            if forceOpaqueBackground {
                UIColor.white.setFill()
                context.fill(bounds)
            }
        case .solidColor:
            UIColor(solidBackgroundColor).setFill()
            context.fill(bounds)
        case .linearGradient:
            drawLinearGradient(
                in: bounds,
                context: context.cgContext,
                startColor: UIColor(linearGradientStartColor),
                endColor: UIColor(linearGradientEndColor)
            )
        case .meshGradient:
            let image = renderMeshGradient(
                meshGradient,
                size: bounds.size,
                scale: renderScale
            )
            image?.draw(in: bounds)
        case .photo:
            if let backgroundPhoto {
                backgroundPhoto.drawAspectFill(in: bounds)
            } else {
                UIColor.systemBackground.setFill()
                context.fill(bounds)
            }
        }
    }

    private static func drawOverlays(
        _ overlays: [EditorOverlayItem],
        in bounds: CGRect
    ) {
        for overlay in overlays {
            let center = CGPoint(
                x: bounds.width * overlay.position.x,
                y: bounds.height * overlay.position.y
            )

            switch overlay.kind {
            case .text(let value), .emoji(let value):
                drawText(value, overlay: overlay, center: center)
            case .symbol(let systemName):
                drawSymbol(systemName, overlay: overlay, center: center)
            case .image(let image):
                let side =
                    min(bounds.width, bounds.height) * 0.28 * overlay.scale
                image.draw(
                    in: CGRect(
                        x: center.x - side / 2,
                        y: center.y - side / 2,
                        width: side,
                        height: side
                    )
                )
            }
        }
    }

    private static func drawText(
        _ value: String,
        overlay: EditorOverlayItem,
        center: CGPoint
    ) {
        let fontSize = 46 * overlay.scale
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: UIColor(overlay.color),
            .strokeColor: UIColor.black.withAlphaComponent(0.35),
            .strokeWidth: -2,
        ]
        let size = value.size(withAttributes: attributes)
        value.draw(
            at: CGPoint(
                x: center.x - size.width / 2,
                y: center.y - size.height / 2
            ),
            withAttributes: attributes
        )
    }

    private static func drawSymbol(
        _ systemName: String,
        overlay: EditorOverlayItem,
        center: CGPoint
    ) {
        let configuration = UIImage.SymbolConfiguration(
            pointSize: 58 * overlay.scale,
            weight: .semibold
        )
        let image = UIImage(
            systemName: systemName,
            withConfiguration: configuration
        )?
        .withTintColor(UIColor(overlay.color), renderingMode: .alwaysOriginal)
        let size = image?.size ?? CGSize(width: 64, height: 64)
        image?.draw(
            at: CGPoint(
                x: center.x - size.width / 2,
                y: center.y - size.height / 2
            )
        )
    }

    private static func drawLinearGradient(
        in bounds: CGRect,
        context: CGContext,
        startColor: UIColor,
        endColor: UIColor
    ) {
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let colors = [startColor.cgColor, endColor.cgColor] as CFArray

        guard
            let gradient = CGGradient(
                colorsSpace: colorSpace,
                colors: colors,
                locations: [0, 1]
            )
        else {
            startColor.setFill()
            context.fill(bounds)
            return
        }

        context.drawLinearGradient(
            gradient,
            start: CGPoint(x: bounds.minX, y: bounds.minY),
            end: CGPoint(x: bounds.maxX, y: bounds.maxY),
            options: []
        )
    }

    private static func renderMeshGradient(
        _ meshGradient: MeshGradient,
        size: CGSize,
        scale: CGFloat
    ) -> UIImage? {
        let renderer = ImageRenderer(
            content: meshGradient.frame(width: size.width, height: size.height)
        )
        renderer.scale = scale
        return renderer.uiImage
    }
}

extension UIImage {
    fileprivate func drawAspectFill(in bounds: CGRect) {
        let widthScale = bounds.width / size.width
        let heightScale = bounds.height / size.height
        let scale = max(widthScale, heightScale)
        let drawSize = CGSize(
            width: size.width * scale,
            height: size.height * scale
        )
        let drawRect = CGRect(
            x: bounds.midX - drawSize.width / 2,
            y: bounds.midY - drawSize.height / 2,
            width: drawSize.width,
            height: drawSize.height
        )
        draw(in: drawRect)
    }
}
