//
//  WaterTrackerSubView.swift
//  FoodTracker
//
//  Created by Luca Proske on 21.02.25.
//

import SwiftUI
// 4.1 Navigation zum Wassertracking
struct WaterTrackerSubView: View {
    @State private var watertrackerPath = NavigationPath()
    var drinksconsum: [DrinksOfTheDay]
    
    var body: some View {
        NavigationStack(path: $watertrackerPath){
            List(drinksconsum) {
                drinkconsum in
                NavigationLink(destination: WaterTrackerView(drinkconsum: drinkconsum)){
                    Text("\(String(format: "%.1f L", drinkconsum.drinkTarget))")
                }
            }
        }
        .navigationDestination(for: DrinksOfTheDay.self){ drink in
            WaterTrackerView(drinkconsum: drink)
        }
    }
}

#Preview {
    DashBoardView()
}
