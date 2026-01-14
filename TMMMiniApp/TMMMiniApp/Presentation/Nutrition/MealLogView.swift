//
//  MealLogView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct MealLogView: View {
    @StateObject private var vm = MealLogViewModel()
    @State private var showAdd = false

    var body: some View {
        NavigationView {
            Group {
                if vm.meals.isEmpty {
                    emptyState
                } else {
                    mealList
                }
            }
            .navigationTitle("Nutrition")
            .navigationBarItems(trailing: addButton)
            .sheet(isPresented: $showAdd) {
                AddMealSheet(viewModel: vm)
            }
        }
    }

    // MARK: - Empty State (iOS 13 compatible)
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "fork.knife")
                .font(.largeTitle)
                .foregroundColor(.secondary)

            Text("No Meals Logged")
                .font(.headline)

            Text("Start logging your nutrition")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
    }

    // MARK: - Meal List
    private var mealList: some View {
        List(vm.meals) { meal in
            VStack(alignment: .leading) {
                Text(meal.name)
                    .font(.headline)
                Text("\(meal.calories) kcal")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }

    // MARK: - Add Button
    private var addButton: some View {
        Button(action: {
            showAdd = true
        }) {
            Image(systemName: "plus")
        }
    }
}
