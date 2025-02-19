//
//  DashBoardView.swift
//  FoodTracker
//
//  Created by Luca Proske on 19.02.25.
//

import SwiftUI
// 3.4 TabView integrieren \\
struct DashBoardView: View {
    @State var entries: [Entry] = [
        Entry(title: "Haferflocken", calories: 300, category: .food),
        Entry(title: "Müsli", calories: 250, category: .snack),
        Entry(title: "Erbeeren", calories: 110, category: .food),
        Entry(title: "Cafe", calories: 80, category: .drink)
    ]
    var body: some View {
        TabView{
            Tab("Liste", systemImage: "list.bullet"){
                NavigationStack {
                    EntryListView(entries: $entries)
                }
            }
            .badge(entries.count)
            Tab("Kcal insgesamt", systemImage: "fork.knife.circle.fill"){
                
            }
        }
    }
}

#Preview {
    DashBoardView()
}
