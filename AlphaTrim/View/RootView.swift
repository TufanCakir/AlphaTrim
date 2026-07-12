//
//  RootView.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftData
import SwiftUI

struct RootView: View {
    private enum Tab: Hashable {
        case editor
        case settings
    }

    @Environment(\.modelContext) private var modelContext
    @Query private var settings: [AppSettings]
    @AppStorage("appThemeRawValue") private var appThemeRawValue = AppTheme
        .system.rawValue
    @AppStorage("appLanguageRawValue") private var appLanguageRawValue =
        AppLanguage.system.rawValue
    @AppStorage("hasMirroredSettingsFromSwiftData") private
        var hasMirroredSettingsFromSwiftData = false
    @State private var selectedTab = Tab.editor
    @State private var showsOnboarding = false

    private var appSettings: AppSettings? {
        settings.first
    }

    private var activeTheme: AppTheme {
        AppTheme(rawValue: appThemeRawValue) ?? .system
    }

    private var activeLanguage: AppLanguage {
        AppLanguage(rawValue: appLanguageRawValue) ?? .system
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            AlphaTrimView()
                .tabItem {
                    Label(
                        "tab.editor".localizedJSON,
                        systemImage: "wand.and.sparkles"
                    )
                }
                .tag(Tab.editor)

            SettingsView()
                .tabItem {
                    Label("tab.settings".localizedJSON, systemImage: "gear")
                }
                .tag(Tab.settings)
        }
        .preferredColorScheme(activeTheme.colorScheme)
        .task {
            let settings = ensureSettingsExist()
            let hasStoredSelection =
                appThemeRawValue != AppTheme.system.rawValue
                || appLanguageRawValue != AppLanguage.system.rawValue

            if hasMirroredSettingsFromSwiftData || hasStoredSelection {
                persistAppStorage(to: settings)
            } else {
                syncAppStorage(from: settings)
            }

            hasMirroredSettingsFromSwiftData = true
            applyLanguage(activeLanguage)
            showsOnboarding = !settings.hasCompletedOnboarding
        }
        .onChange(of: appLanguageRawValue) { _, newValue in
            applyLanguage(AppLanguage(rawValue: newValue) ?? .system)
        }
        .fullScreenCover(isPresented: $showsOnboarding) {
            OnboardingView {
                let settings = ensureSettingsExist()
                settings.hasCompletedOnboarding = true
                showsOnboarding = false
            }
        }
    }

    private func syncAppStorage(from settings: AppSettings) {
        appThemeRawValue = settings.themeRawValue
        appLanguageRawValue = settings.appLanguageRawValue
    }

    private func persistAppStorage(to settings: AppSettings) {
        settings.themeRawValue = appThemeRawValue
        settings.appLanguageRawValue = appLanguageRawValue
    }

    private func applyLanguage(_ language: AppLanguage) {
        LocalizationService.shared.languageCodeOverride = language.languageCode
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
    RootView()
        .modelContainer(for: AppSettings.self, inMemory: true)
}
