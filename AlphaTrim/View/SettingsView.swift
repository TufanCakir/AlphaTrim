//
//  SettingsView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftData
import SwiftUI

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.openURL) private var openURL
    @Query private var settings: [AppSettings]
    @AppStorage("appThemeRawValue") private var selectedThemeRawValue = AppTheme
        .system.rawValue
    @AppStorage("appLanguageRawValue") private var selectedLanguageRawValue =
        AppLanguage.system.rawValue
    @State private var viewModel = SettingsViewModel()
    @State private var showsOnboarding = false

    private var appSettings: AppSettings? {
        settings.first
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(viewModel.text("settings.section.appearance")) {
                    Picker(
                        viewModel.text("settings.theme"),
                        selection: themeRawValueBinding
                    ) {
                        ForEach(viewModel.availableThemes) { theme in
                            Text(viewModel.title(for: theme)).tag(
                                theme.rawValue
                            )
                        }
                    }
                    .pickerStyle(.segmented)

                    Picker(
                        viewModel.text("settings.language"),
                        selection: languageRawValueBinding
                    ) {
                        ForEach(AppLanguage.allCases) { language in
                            Text(viewModel.text(language.titleKey)).tag(
                                language.rawValue
                            )
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section(viewModel.text("settings.section.about")) {
                    Button {
                        showsOnboarding = true
                    } label: {
                        Label(
                            viewModel.text("settings.onboarding"),
                            systemImage: "questionmark.circle"
                        )
                    }

                    Button {
                        openURL(AppReviewService.writeReviewURL)
                    } label: {
                        Label(
                            viewModel.text("settings.rateApp"),
                            systemImage: "star.bubble"
                        )
                    }

                    LabeledContent(
                        viewModel.text("settings.app.version"),
                        value: viewModel.appVersion
                    )
                    LabeledContent(
                        viewModel.text("settings.app.build"),
                        value: viewModel.buildNumber
                    )
                    LabeledContent(
                        viewModel.text("settings.system.ios"),
                        value: viewModel.iOSVersion
                    )
                }
            }
            .navigationTitle(viewModel.text("settings.title"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showsOnboarding = true
                    } label: {
                        Image(systemName: "questionmark.circle")
                    }
                    .accessibilityLabel(viewModel.text("settings.onboarding"))
                }
            }
            .task {
                persistAppStorage(to: ensureSettingsExist())
            }
            .sheet(isPresented: $showsOnboarding) {
                OnboardingView {
                    showsOnboarding = false
                }
            }
        }
    }

    private var themeRawValueBinding: Binding<String> {
        Binding {
            selectedThemeRawValue
        } set: { newValue in
            selectedThemeRawValue = newValue
            let settings = ensureSettingsExist()
            settings.themeRawValue = newValue
        }
    }

    private var languageRawValueBinding: Binding<String> {
        Binding {
            selectedLanguageRawValue
        } set: { newValue in
            selectedLanguageRawValue = newValue
            let settings = ensureSettingsExist()
            settings.appLanguageRawValue = newValue
            LocalizationService.shared.languageCodeOverride =
                settings.appLanguage.languageCode
        }
    }

    private func persistAppStorage(to settings: AppSettings) {
        settings.themeRawValue = selectedThemeRawValue
        settings.appLanguageRawValue = selectedLanguageRawValue
        LocalizationService.shared.languageCodeOverride =
            AppLanguage(rawValue: selectedLanguageRawValue)?.languageCode
    }

    @discardableResult
    private func ensureSettingsExist() -> AppSettings {
        if let appSettings {
            return appSettings
        }

        let newSettings = AppSettings()
        modelContext.insert(newSettings)
        return newSettings
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: AppSettings.self, inMemory: true)
}
