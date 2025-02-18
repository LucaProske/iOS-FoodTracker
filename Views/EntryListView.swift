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
        Entry(title: "Haferflocken", calories: "300", category: .food),
        Entry(title: "Müsli", calories: "250", category: .snack),
        Entry(title: "Erbeeren", calories: "110", category: .food),
        Entry(title: "Cafe", calories: "80", category: .drink)
    ]
    @State private var showAlert = false
    @State private var showSheet = false
    var body: some View {
        // 1.4 Liste hinzufügen, 1.5 Styling hinzufügen \\
        List {
            VStack(alignment: .trailing){
                Button("Alles Löschen"){
                    showAlert.toggle()
                }
                .tint(.red)
            }
            Section("Mahlzeiten: \(entries.count)") {
                EntrySubView(entries: $entries)
            }
            .padding()
                Button("Mahlzeit hinzufügen"){
                    showSheet.toggle()
                }
        }
        .listStyle(.grouped)
        .sheet(isPresented: $showSheet) {
            AddEntrie(entries: $entries)
                .presentationDragIndicator(.visible)
                .presentationDetents([.medium, .large])
        }
        // 2.1 Löschen Alert \\
        .alert("Achtung!", isPresented: $showAlert){
            Button("Abbrechen", role: .cancel){}
            Button("Alles löschen" ,role: .destructive){
                entries.removeAll()
            }
        } message: {
            Text("Möchten sie wirklich alle Einträge löschen ?")
        }
    }
}


#Preview {
    EntryListView()
}
