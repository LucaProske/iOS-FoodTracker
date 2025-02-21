//
//  EntrySubView.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import SwiftUI

struct EntrySubView: View {
    @Binding var entries: [Entry]
    //@State private var selectedEntry: Entry?
//    @State private var watertrackerPath = NavigationPath()
//    @State private var drinkconsum: [DrinksOfTheDay] = [
//        DrinksOfTheDay(drinkTarget: 2, drinksConsumed: [Drinks(quantity: 2, typ: .wasser)]),
//        DrinksOfTheDay(drinkTarget: 3, drinksConsumed: [Drinks(quantity: 2, typ: .kaffe)])
//    ]
    var body: some View {
        
        ForEach(entries) { entry in
                HStack {
                    Text(String(format: "%.1f Kcal", entry.calories))
                        .font(.caption)
                    Spacer()
                    Text(entry.title)
                    Divider()
                    NavigationLink(destination: DetailView(entry: entry)){}
                        .frame(width: 10)
                }
                // 1.6 Swipe Action "Löschen" integrieren \\
                .swipeActions {
                    Button(role: .destructive) {
                        if let index = entries.firstIndex(where: {$0 == entry}) {
                            entries.remove(at: index)
                        }
                    } label: {
                        Label("delete", systemImage: "trash")
                    }
                }
                // 2.3 Details Sheet \\
                //            .sheet(item: $selectedEntry) { entry in
                //                Text("\(entry.date, style: .date)")
                //                    .presentationDragIndicator(.visible)
                //                    .presentationDetents([.medium])
                //
        }
    }
}


#Preview {
    DashBoardView()
}
