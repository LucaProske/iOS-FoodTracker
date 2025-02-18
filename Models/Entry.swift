//
//  Entry.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import Foundation
enum EntryType: String, CaseIterable {
    case food = "Essen"
    case drink = "Trinken"
    case snack = "Snacks"
    case other = "Andere"
}
// 1.2 Objekte erstellen \\
struct Entry: Identifiable, Equatable {
    var id: UUID = UUID()
    var title: String
    var date = Date()
    var calories: String
    var category: EntryType
}
