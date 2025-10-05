//
//  Mood.swift
//  MoodyMeditations
//
//  Created by Amber Hatfield on 10/2/25.
//

import Foundation

enum Mood: String, Codable {
    case good
    case bad
}

extension Mood {
    var displayName: String {
        switch self {
        case .good: return "Good"
        case .bad: return "Bad"
        }
    }
}
