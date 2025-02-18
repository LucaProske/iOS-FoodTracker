//
//  AddEntrie.swift
//  FoodTracker
//
//  Created by Luca Proske on 18.02.25.
//

import SwiftUI
// 2.2 Hinzufügen Form \\
struct AddEntrie: View {
    @Binding var entries: [Entry]
    @State private var entryName = ""
    @State private var entryCalories = ""
    @State private var entrieCategory: EntryType = .other
    var body: some View {
        Form{
            Section{
                TextField("Mahlzeit eintragen", text: $entryName)
                TextField("Kalorien eintragen", text: $entryCalories)
                Picker("Kategorie", selection: $entrieCategory) {
                    ForEach(EntryType.allCases, id: \.rawValue){
                        category in Text(category.rawValue).tag(category)
                    }
                }
            }
            Button("Einfügen") {
                if !entryName.isEmpty {
                    entries.append(
                        Entry(title: entryName, calories: entryCalories, category: entrieCategory)
                    )
                }
            }
        }
    }
}

#Preview {
    AddEntrie(entries: .constant([]))
}
