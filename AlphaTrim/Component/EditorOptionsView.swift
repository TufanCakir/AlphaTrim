//
//  EditorOptionsView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftUI

struct EditorOptionsView: View {
    @Bindable var viewModel: AlphaTrimViewModel

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                Picker(
                    "editor.background".localizedJSON,
                    selection: $viewModel.backgroundStyle
                ) {
                    ForEach(ExportBackgroundStyle.allCases) { style in
                        Text(style.titleKey.localizedJSON).tag(style)
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .leading)
                .onChange(of: viewModel.backgroundStyle) { _, _ in
                    viewModel.refreshExportIfPossible()
                }

                Picker(
                    "editor.export.format".localizedJSON,
                    selection: $viewModel.selectedExportFormat
                ) {
                    ForEach(viewModel.supportedExportFormats) { format in
                        Text(format.title).tag(format)
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .leading)
                .onChange(of: viewModel.selectedExportFormat) { _, _ in
                    viewModel.refreshExportIfPossible()
                }
            }

            controlsForSelectedBackground

            if !viewModel.selectedExportFormat.supportsTransparency {
                Label(
                    "editor.export.noTransparency".localizedJSON,
                    systemImage: "info.circle"
                )
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(12)
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color.secondary.opacity(0.18))
        }
    }

    @ViewBuilder
    private var controlsForSelectedBackground: some View {
        switch viewModel.backgroundStyle {
        case .transparent:
            EmptyView()
        case .solidColor:
            ColorPicker(
                "editor.background.color".localizedJSON,
                selection: $viewModel.solidBackgroundColor,
                supportsOpacity: false
            )
            .onChange(of: viewModel.solidBackgroundColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
        case .linearGradient:
            HStack(spacing: 12) {
                ColorPicker(
                    "editor.gradient.start".localizedJSON,
                    selection: $viewModel.linearGradientStartColor,
                    supportsOpacity: false
                )
                ColorPicker(
                    "editor.gradient.end".localizedJSON,
                    selection: $viewModel.linearGradientEndColor,
                    supportsOpacity: false
                )
            }
            .onChange(of: viewModel.linearGradientStartColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
            .onChange(of: viewModel.linearGradientEndColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
        case .meshGradient:
            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: 8
            ) {
                ColorPicker(
                    "editor.mesh.topLeft".localizedJSON,
                    selection: $viewModel.meshTopLeftColor,
                    supportsOpacity: false
                )
                ColorPicker(
                    "editor.mesh.topRight".localizedJSON,
                    selection: $viewModel.meshTopRightColor,
                    supportsOpacity: false
                )
                ColorPicker(
                    "editor.mesh.bottomLeft".localizedJSON,
                    selection: $viewModel.meshBottomLeftColor,
                    supportsOpacity: false
                )
                ColorPicker(
                    "editor.mesh.bottomRight".localizedJSON,
                    selection: $viewModel.meshBottomRightColor,
                    supportsOpacity: false
                )
            }
            .onChange(of: viewModel.meshTopLeftColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
            .onChange(of: viewModel.meshTopRightColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
            .onChange(of: viewModel.meshBottomLeftColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
            .onChange(of: viewModel.meshBottomRightColor) { _, _ in
                viewModel.refreshExportIfPossible()
            }
        case .photo:
            Label(
                "editor.background.photo.hint".localizedJSON,
                systemImage: "photo.fill"
            )
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
