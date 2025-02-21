//
//  DrinksOfTheDay.swift
//  FoodTracker
//
//  Created by Luca Proske on 20.02.25.
//

import Foundation
struct DrinksOfTheDay: Identifiable, Hashable {
    var id: UUID = UUID()
    
    var day = Date()
    var drinkTarget: Double
    var drinksConsumed: [Drinks]
}
