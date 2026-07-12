//
//  SettingsViewModel.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Observation
import UIKit

@Observable
final class SettingsViewModel {
    private let themeCatalog: ThemeCatalog

    init(themeCatalog: ThemeCatalog = ThemeCatalogService.loadCatalog()) {
        self.themeCatalog = themeCatalog
    }

    var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString")
            as? String ?? "-"
    }

    var buildNumber: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
            ?? "-"
    }

    var iOSVersion: String {
        UIDevice.current.systemVersion
    }

    var availableThemes: [AppTheme] {
        let themes = themeCatalog.themes.compactMap {
            AppTheme(rawValue: $0.id)
        }
        return themes.isEmpty ? AppTheme.allCases : themes
    }

    func title(for theme: AppTheme) -> String {
        let titleKey =
            themeCatalog.themes.first { $0.id == theme.rawValue }?.titleKey
            ?? theme.titleKey
        return titleKey.localizedJSON
    }

    func text(_ key: String) -> String {
        key.localizedJSON
    }
}
