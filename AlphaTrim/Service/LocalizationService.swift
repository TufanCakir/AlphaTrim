//
//  LocalizationService.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

final class LocalizationService {
    static let shared = LocalizationService()

    private let fallbackLanguageCode = "en"
    private var tables: [String: [String: String]] = [:]
    var languageCodeOverride: String?

    private init() {}

    func text(_ key: String) -> String {
        table(for: currentLanguageCode)[key]
            ?? table(for: fallbackLanguageCode)[key]
            ?? key
    }

    private var currentLanguageCode: String {
        if let languageCodeOverride {
            return languageCodeOverride
        }

        let code =
            Locale.current.language.languageCode?.identifier
            ?? fallbackLanguageCode
        return code == "de" ? "de" : fallbackLanguageCode
    }

    private func table(for languageCode: String) -> [String: String] {
        if let cachedTable = tables[languageCode] {
            return cachedTable
        }

        let loadedTable = loadTable(for: languageCode)
        tables[languageCode] = loadedTable
        return loadedTable
    }

    private func loadTable(for languageCode: String) -> [String: String] {
        guard
            let url = Bundle.main.url(
                forResource: languageCode,
                withExtension: "json"
            ),
            let data = try? Data(contentsOf: url),
            let table = try? JSONDecoder().decode(
                [String: String].self,
                from: data
            )
        else {
            return [:]
        }

        return table
    }
}

extension String {
    var localizedJSON: String {
        LocalizationService.shared.text(self)
    }
}
