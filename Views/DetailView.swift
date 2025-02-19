//
//  DetailView.swift
//  FoodTracker
//
//  Created by Luca Proske on 19.02.25.
//

import SwiftUI
// 3.3 Detailansicht Navigation \\
struct DetailView: View {
    let entry: Entry
//    @State private var selectedEntryName: Entry?
    var body: some View {
            Text("\(entry.category.rawValue)")
    }
}


//#Preview {
//    DetailView(entry: .)
//}
