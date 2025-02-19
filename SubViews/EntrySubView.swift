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
            HStack {
                Text(String(format: "%.1fKcal", entry.calories))
                    .font(.caption)
                    .background{
                        RoundedRectangle(cornerRadius: 15)
                            .foregroundStyle(.red)
                            .opacity(0.5)
                    }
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
            .sheet(item: $selectedEntry) { entry in
                Text("\(entry.date, style: .date)")
                    .presentationDragIndicator(.visible)
                    .presentationDetents([.medium])
            }
        }
    }
}

//#Preview {
//    EntryListView()
//}
