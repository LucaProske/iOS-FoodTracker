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
        Entry(id: "Supplemment", title: "Eiweißshake", calories: 56),
        Entry(id: "Snack", title: "Erbeeren", calories: 110),
        Entry(id: "Getränk", title: "Cafe", calories: 80)
    ]
    @State private var showAlert = false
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
//            .background{
//                RoundedRectangle(cornerRadius: 15)
//                    .foregroundStyle(.white)
//                    .shadow(radius: 5)
//                    .frame(width: 380)
//            }
            .padding()
        }
        .listStyle(.grouped)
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
