//
//  ExportPreviewBackgroundView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct ExportPreviewBackgroundView: View {
    @Bindable var viewModel: AlphaTrimViewModel

    var body: some View {
        switch viewModel.backgroundStyle {
        case .transparent:
            CheckerboardView()
        case .solidColor:
            viewModel.solidBackgroundColor
        case .linearGradient:
            LinearGradient(
                colors: [
                    viewModel.linearGradientStartColor,
                    viewModel.linearGradientEndColor,
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .meshGradient:
            viewModel.meshGradient
        case .photo:
            if let backgroundPhoto = viewModel.backgroundPhoto {
                Image(uiImage: backgroundPhoto)
                    .resizable()
                    .scaledToFill()
            } else {
                Color(.systemBackground)
            }
        }
    }
}
