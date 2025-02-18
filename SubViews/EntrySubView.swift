//
//  EntrySubView.swift
//  FoodTracker
//
//  Created by Luca Proske on 17.02.25.
//

import SwiftUI

struct EntrySubView: View {
    @Binding var entries: [Entry]
    @State private var selectedEntry: Entry?
    var body: some View {
        
        ForEach(entries) { entry in
            HStack{
                Button(action: {
                    selectedEntry = entry
                }) {
                    Text(entry.title)
                        .font(.headline)
                        .foregroundStyle(.black)
                }
                Spacer()
                Text("\(entry.calories) Kcal")
                    .background{
                        RoundedRectangle(cornerRadius: 15)
                            .foregroundStyle(.gray)
                            .frame(width: 70, height: 30)
                            .opacity(0.4)
                    }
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
            .sheet(item: $selectedEntry) { entry in
                Text("\(entry.date, style: .date)")
                    .presentationDragIndicator(.visible)
                    .presentationDetents([.medium, .large])
            }
        }
    }
}

#Preview {
    EntryListView()
}
