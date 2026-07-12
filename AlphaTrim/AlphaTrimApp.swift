//
//  AlphaTrimApp.swift
//  Clean
//
//  Created by Tufan Cakir on 12.07.26.
//

import SwiftData
import SwiftUI

@main
struct AlphaTrimApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: AppSettings.self)
    }
}
