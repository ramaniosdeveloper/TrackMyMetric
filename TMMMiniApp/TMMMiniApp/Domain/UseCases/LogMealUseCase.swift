//
//  LogMealUseCase.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

final class LogMealUseCase {
    private let repository: MealRepository

    init(repository: MealRepository) {
        self.repository = repository
    }

    func execute(meal: Meal) {
        repository.saveMeal(meal)
    }
}
