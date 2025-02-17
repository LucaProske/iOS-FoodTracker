//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import SwiftUI
// 1.3 Array anlegen \\
struct EntryListView: View {
    var entries: [Entry] = [
        Entry(id: "Frühstück", title: "Haferflocken", calories: 250),
        Entry(id: "Supplement", title: "Eiweißshake", calories: 56),
        Entry(id: "Abendessen", title: "Reis mit Hänchen", calories: 245),
        Entry(id: "Getränk", title: "Pepsi Max", calories: 550)
    ]
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    EntryListView()
}
