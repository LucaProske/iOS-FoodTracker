//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import SwiftUI
// 1.3 Array anlegen \\
struct EntryListView: View {
    @State var entries: [Entry] = [
        Entry(id: "Frühstück", title: "Haferflocken", calories: 250),
        Entry(id: "Supplement", title: "Eiweißshake", calories: 56),
        Entry(id: "Abendessen", title: "Reis mit Hänchen", calories: 245),
        Entry(id: "Getränk", title: "Pepsi Max", calories: 550)
    ]
    var body: some View {
        // 1.4 Liste hinzufügen, 1.5 Styling hinzufügen \\
            List {
                Section("Mahlzeiten \(entries.count)") {
                    ForEach(entries) { entry in
                        Text(entry.title)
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
                    }
                }
            }
            .listStyle(.grouped)
    }
}

    #Preview {
        EntryListView()
    }
