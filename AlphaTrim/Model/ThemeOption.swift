//
//  ThemeOption.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

struct ThemeOption: Decodable, Identifiable {
    let id: String
    let titleKey: String
}

struct ThemeCatalog: Decodable {
    let themes: [ThemeOption]

    static let fallback = ThemeCatalog(
        themes: [
            ThemeOption(id: "system", titleKey: "settings.theme.system"),
            ThemeOption(id: "light", titleKey: "settings.theme.light"),
            ThemeOption(id: "dark", titleKey: "settings.theme.dark"),
        ]
    )
}
