//
//  DetailView.swift
//  FoodTracker
//
//  Created by Luca Proske on 19.02.25.
//

import SwiftUI
struct DetailView: View {
    @Binding var entries: [Entry]
    var body: some View {
        Text("Hallo ich bin Luca")
    }
}


#Preview {
    DetailView(entries: .constant([]))
}
