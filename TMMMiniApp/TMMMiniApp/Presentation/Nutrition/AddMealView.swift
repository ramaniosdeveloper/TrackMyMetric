//
//  AddMealView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct AddMealView: View {

    @Environment(\.presentationMode) private var presentationMode

    @State private var name = ""
    @State private var calories = ""

    let onSave: (Meal) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Meal")) {
                    TextField("Food name", text: $name)
                    TextField("Calories", text: $calories)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Log Meal")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        save()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }

    private var isValid: Bool {
        !name.isEmpty && Int(calories) != nil
    }

    private func save() {
        let meal = Meal(
            name: name,
            calories: Int(calories) ?? 0,
            protein: 0,
            carbs: 0,
            fat: 0
        )
        onSave(meal)
        presentationMode.wrappedValue.dismiss()
    }
}
