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
        // 1.4 Liste hinzufügen, 1.5 Styling hinzufügen \\
        VStack {
            List {
                Section("Mahlzeiten \(entries.count)") {
                    ForEach(entries) { entry in
                        Text("\(entry.id): \(entry.title)")
                    }
                    .cornerRadius(15)
                }
            }
            .listStyle(.grouped)
        }
    }
}

#Preview {
    EntryListView()
}
