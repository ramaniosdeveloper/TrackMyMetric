//
//  MealRepository.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

protocol MealRepository {
    func saveMeal(_ meal: Meal)
    func fetchMeals() -> [Meal]
}
