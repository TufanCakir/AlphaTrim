//
//  ExportBackgroundStyle.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import Foundation

enum ExportBackgroundStyle: String, CaseIterable, Identifiable, Codable {
    case transparent
    case solidColor
    case linearGradient
    case meshGradient
    case photo

    var id: String { rawValue }

    var titleKey: String {
        switch self {
        case .transparent:
            "editor.background.transparent"
        case .solidColor:
            "editor.background.solid"
        case .linearGradient:
            "editor.background.linear"
        case .meshGradient:
            "editor.background.mesh"
        case .photo:
            "editor.background.photo"
        }
    }
}
