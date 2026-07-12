//
//  AppReviewService.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

enum AppReviewService {
    static let appStoreID = "6790006492"

    static var writeReviewURL: URL {
        URL(
            string:
                "https://apps.apple.com/app/id\(appStoreID)?action=write-review"
        )!
    }
}
