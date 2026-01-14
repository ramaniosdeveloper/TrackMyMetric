//
//  CoreDataStack.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import CoreData

final class CoreDataStack {

    static let shared = CoreDataStack()

    private init() {}

    lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "TMMMini")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("CoreData error: \(error)")
            }
        }
        return container
    }()

    var context: NSManagedObjectContext {
        container.viewContext
    }

    // MARK: - Save Meal
    func saveMeal(_ meal: Meal) {
        let entity = MealEntity(context: context)
        entity.id = meal.id
        entity.name = meal.name
        entity.calories = Int32(meal.calories)
        entity.protein = Int32(meal.protein)
        entity.carbs = Int32(meal.carbs)
        entity.fat = Int32(meal.fat)
        entity.date = meal.date

        saveContext()
    }

    // MARK: - Fetch Meals
    func fetchMeals() -> [Meal] {
        let request: NSFetchRequest<MealEntity> = MealEntity.fetchRequest()

        do {
            return try context.fetch(request).map {
                Meal(
                    id: $0.id ?? UUID(),
                    name: $0.name ?? "",
                    calories: Int($0.calories),
                    protein: Int($0.protein),
                    carbs: Int($0.carbs),
                    fat: Int($0.fat),
                    date: $0.date ?? Date()
                )
            }
        } catch {
            return []
        }
    }

    private func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }
}
