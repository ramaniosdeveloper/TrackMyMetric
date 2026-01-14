//
//  HealthKitManager.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import HealthKit

final class HealthKitManager: HealthRepository {
    private let store = HKHealthStore()

    func requestPermission(completion: @escaping (Bool) -> Void) {
        guard HKHealthStore.isHealthDataAvailable() else {
            completion(false); return
        }

        let types: Set = [
            HKQuantityType.quantityType(forIdentifier: .stepCount)!,
            HKQuantityType.quantityType(forIdentifier: .activeEnergyBurned)!
        ]

        store.requestAuthorization(toShare: [], read: types) { success, _ in
            completion(success)
        }
    }

    func fetchToday(completion: @escaping (DailyHealthSummary) -> Void) {
        completion(.mock) // replace with HKStatisticsQuery
    }

    func fetchLast7Days(completion: @escaping ([DailyHealthSummary]) -> Void) {
        completion(Array(repeating: .mock, count: 7))
    }
}
