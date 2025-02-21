//
//  WaterTrackerView.swift
//  FoodTracker
//
//  Created by Luca Proske on 20.02.25.
//

import SwiftUI

struct WaterTrackerView: View {
    
    var drinkconsum: DrinksOfTheDay
    var body: some View {
        Text("Hello, World!")
        Text("\(String(format: "%.1f L", drinkconsum.drinkTarget))")
    }
}

//#Preview {
//    WaterTrackerView()
//}
