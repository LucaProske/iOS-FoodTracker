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
    @State private var entryCalories: Double = 0
    @State private var entrieCategory: EntryType = .other
    @Environment(\.dismiss) var dismiss: DismissAction
    var body: some View {
        Form{
            Section{
                TextField("Mahlzeit eintragen", text: $entryName)
                Slider(value: $entryCalories, in: 1...3000, step: 1)
                Text(String(format: "%.2f", entryCalories))
                Picker("Kategorie", selection: $entrieCategory) {
                    ForEach(EntryType.allCases, id: \.rawValue){
                        category in Text(category.rawValue).tag(category)
                    }
                }
            }
            Button("Hinzufügen") {
                if !entryName.isEmpty {
                    entries.append(
                        Entry(title: entryName, calories: entryCalories, category: entrieCategory)
                    )
                }
                dismiss()
            }
        }
    }
}

#Preview {
    AddEntrie(entries: .constant([]))
}
