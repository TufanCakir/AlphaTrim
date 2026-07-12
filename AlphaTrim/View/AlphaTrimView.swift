//
//  AlphaTrimView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import PhotosUI
import SwiftData
import SwiftUI

struct AlphaTrimView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var settings: [AppSettings]
    @State private var selectedItem: PhotosPickerItem?
    @State private var backgroundPhotoItem: PhotosPickerItem?
    @State private var stickerItem: PhotosPickerItem?
    @State private var showsOnboarding = false
    @State private var viewModel = AlphaTrimViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    AlphaTrimPreviewView(viewModel: viewModel)
                    EditorToolboxView(
                        viewModel: viewModel,
                        backgroundPhotoItem: $backgroundPhotoItem,
                        stickerItem: $stickerItem
                    )
                    EditorOptionsView(viewModel: viewModel)
                    ExportActionsView(
                        viewModel: viewModel,
                        selectedItem: $selectedItem,
                        onSuccessfulPhotoSave: recordSuccessfulPhotoSave
                    )
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("AlphaTrim")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showsOnboarding = true
                    } label: {
                        Image(systemName: "questionmark.circle")
                    }
                    .accessibilityLabel("settings.onboarding".localizedJSON)
                }
            }
            .onChange(of: selectedItem) { _, newItem in
                guard let newItem else {
                    return
                }

                Task {
                    await viewModel.loadAndRemoveBackground(from: newItem)
                }
            }
            .onChange(of: backgroundPhotoItem) { _, newItem in
                guard let newItem else {
                    return
                }

                Task {
                    await viewModel.loadBackgroundPhoto(from: newItem)
                }
            }
            .onChange(of: stickerItem) { _, newItem in
                guard let newItem else {
                    return
                }

                Task {
                    await viewModel.loadSticker(from: newItem)
                }
            }
            .sheet(isPresented: $showsOnboarding) {
                OnboardingView {
                    showsOnboarding = false
                }
            }
        }
    }

    private func recordSuccessfulPhotoSave() -> Bool {
        let settings = ensureSettingsExist()
        settings.successfulExportCount += 1

        guard
            settings.successfulExportCount >= 3,
            settings.lastVersionPromptedForReview != currentAppVersion
        else {
            return false
        }

        settings.lastVersionPromptedForReview = currentAppVersion
        return true
    }

    private var currentAppVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString")
            as? String ?? ""
    }

    @discardableResult
    private func ensureSettingsExist() -> AppSettings {
        if let appSettings = settings.first {
            return appSettings
        }

        let newSettings = AppSettings()
        modelContext.insert(newSettings)
        return newSettings
    }
}

#Preview {
    AlphaTrimView()
}
