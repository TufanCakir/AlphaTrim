//
//  ThemeCatalogService.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

enum ThemeCatalogService {
    static func loadCatalog() -> ThemeCatalog {
        guard
            let url = Bundle.main.url(
                forResource: "theme",
                withExtension: "json"
            ),
            let data = try? Data(contentsOf: url),
            let catalog = try? JSONDecoder().decode(
                ThemeCatalog.self,
                from: data
            )
        else {
            return .fallback
        }

        return catalog
    }
}
