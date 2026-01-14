//
//  AddMealSheet.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct AddMealSheet: View {

    @ObservedObject var viewModel: MealLogViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            TextField("Food Name", text: $viewModel.name)

            TextField("Calories", text: $viewModel.calories)
                .keyboardType(.numberPad)

            HStack {
                TextField("Protein", text: $viewModel.protein)
                TextField("Carbs", text: $viewModel.carbs)
                TextField("Fat", text: $viewModel.fat)
            }

            Button("Save") {
                viewModel.saveMeal()
                dismiss()
            }
            .disabled(!viewModel.isValid)
        }
        .navigationTitle("Add Meal")
    }
}

