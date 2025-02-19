//
//  Entry.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import Foundation
// 1.2 Objekte erstellen \\
struct Entry: Identifiable, Equatable {
    var id: UUID = UUID()
    var title: String
    var date = Date()
    var calories: Double
    var category: EntryType
}
