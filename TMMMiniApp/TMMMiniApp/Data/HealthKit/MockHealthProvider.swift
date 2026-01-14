//
//  MockHealthProvider.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

final class MockHealthProvider: HealthRepository {

    // MARK: - Permission
    func requestPermission(completion: @escaping (Bool) -> Void) {
        completion(true)
    }

    // MARK: - Today Summary
    func fetchToday(completion: @escaping (DailyHealthSummary) -> Void) {
        completion(DailyHealthSummary.mock)
    }

    // MARK: - Last 7 Days
    func fetchLast7Days(completion: @escaping ([DailyHealthSummary]) -> Void) {
        let data = (0..<7).map { offset in
            DailyHealthSummary(
                date: Calendar.current.date(byAdding: .day, value: -offset, to: Date())!,
                steps: Int.random(in: 4000...12000),
                calories: Int.random(in: 300...900),
                goal: 10000
            )
        }
        completion(data)
    }
}
