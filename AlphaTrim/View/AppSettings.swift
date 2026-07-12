//
//  AppSettings.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftData
import SwiftUI

@Model
final class AppSettings {
    var themeRawValue: String
    var appLanguageRawValue: String
    var hasCompletedOnboarding: Bool
    var successfulExportCount: Int
    var lastVersionPromptedForReview: String

    init(
        theme: AppTheme = .system,
        appLanguage: AppLanguage = .system,
        hasCompletedOnboarding: Bool = false,
        successfulExportCount: Int = 0,
        lastVersionPromptedForReview: String = ""
    ) {
        self.themeRawValue = theme.rawValue
        self.appLanguageRawValue = appLanguage.rawValue
        self.hasCompletedOnboarding = hasCompletedOnboarding
        self.successfulExportCount = successfulExportCount
        self.lastVersionPromptedForReview = lastVersionPromptedForReview
    }

    var theme: AppTheme {
        get { AppTheme(rawValue: themeRawValue) ?? .system }
        set { themeRawValue = newValue.rawValue }
    }

    var appLanguage: AppLanguage {
        get { AppLanguage(rawValue: appLanguageRawValue) ?? .system }
        set { appLanguageRawValue = newValue.rawValue }
    }
}

enum AppTheme: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var titleKey: String {
        switch self {
        case .system:
            "settings.theme.system"
        case .light:
            "settings.theme.light"
        case .dark:
            "settings.theme.dark"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            nil
        case .light:
            .light
        case .dark:
            .dark
        }
    }
}

enum AppLanguage: String, CaseIterable, Identifiable {
    case system
    case german
    case english

    var id: String { rawValue }

    var titleKey: String {
        switch self {
        case .system:
            "settings.language.system"
        case .german:
            "settings.language.german"
        case .english:
            "settings.language.english"
        }
    }

    var languageCode: String? {
        switch self {
        case .system:
            nil
        case .german:
            "de"
        case .english:
            "en"
        }
    }
}
