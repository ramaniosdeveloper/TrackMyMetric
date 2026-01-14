//
//  MealLogViewModel.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI
import Combine   // 🔴 REQUIRED

final class MealLogViewModel: ObservableObject {

    // MARK: - Published properties
    @Published var meals: [Meal] = []

    @Published var name: String = ""
    @Published var calories: String = ""
    @Published var protein: String = ""
    @Published var carbs: String = ""
    @Published var fat: String = ""

    // MARK: - Dependencies
    private let repository: MealRepository
    private let logMealUseCase: LogMealUseCase

    // MARK: - Init
    init(repository: MealRepository = MealRepositoryImpl()) {
        self.repository = repository
        self.logMealUseCase = LogMealUseCase(repository: repository)
        loadMeals()
    }

    // MARK: - Validation
    var isValid: Bool {
        !name.isEmpty &&
        Int(calories) != nil &&
        Int(protein) != nil &&
        Int(carbs) != nil &&
        Int(fat) != nil
    }

    // MARK: - Actions
    func saveMeal() {
        guard isValid else { return }

        let meal = Meal(
            name: name,
            calories: Int(calories)!,
            protein: Int(protein)!,
            carbs: Int(carbs)!,
            fat: Int(fat)!
        )

        logMealUseCase.execute(meal: meal)
        clearForm()
        loadMeals()
    }

    func loadMeals() {
        meals = repository.fetchMeals()
    }

    private func clearForm() {
        name = ""
        calories = ""
        protein = ""
        carbs = ""
        fat = ""
    }
}
