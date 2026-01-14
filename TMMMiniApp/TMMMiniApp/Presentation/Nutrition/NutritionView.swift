//
//  NutritionView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct NutritionView: View {

    @State private var meals: [Meal] = []
    @State private var showAddMeal = false

    var body: some View {
        NavigationView {
            VStack {
                if meals.isEmpty {
                    emptyState
                } else {
                    mealList
                }
            }
            .navigationTitle("Nutrition")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showAddMeal = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddMeal) {
                AddMealView { meal in
                    meals.append(meal)
                }
            }
        }
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "fork.knife")
                .font(.largeTitle)
                .foregroundColor(.secondary)

            Text("No meals logged yet")
                .font(.headline)

            Text("Tap + to log your first meal")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
    }

    // MARK: - Meal List
    private var mealList: some View {
        List(meals) { meal in
            VStack(alignment: .leading, spacing: 4) {
                Text(meal.name)
                    .font(.headline)

                Text("\(meal.calories) kcal")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}
