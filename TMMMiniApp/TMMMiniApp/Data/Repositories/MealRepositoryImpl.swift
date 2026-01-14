//
//  MealRepositoryImpl.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

final class MealRepositoryImpl: MealRepository {

    private let coreData: CoreDataStack

    init(coreData: CoreDataStack = .shared) {
        self.coreData = coreData
    }

    func saveMeal(_ meal: Meal) {
        coreData.saveMeal(meal)
    }

    func fetchMeals() -> [Meal] {
        coreData.fetchMeals()
    }
}
