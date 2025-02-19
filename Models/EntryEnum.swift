//
//  EntryEnum.swift
//  FoodTracker
//
//  Created by Luca Proske on 19.02.25.
//

import Foundation
enum EntryType: String, CaseIterable {
    case food = "Essen"
    case drink = "Trinken"
    case snack = "Snacks"
    case other = "Andere"
}
