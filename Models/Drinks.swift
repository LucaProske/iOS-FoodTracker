//
//  Drinks.swift
//  FoodTracker
//
//  Created by Luca Proske on 20.02.25.
//

import Foundation

struct Drinks: Identifiable, Hashable {
    var id: UUID = UUID()
    
    var quantity: Double
    var typ: DrinkTyp
}
