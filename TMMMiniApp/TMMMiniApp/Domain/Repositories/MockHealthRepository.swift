//
//  MockHealthRepository.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//
import Foundation

final class MockHealthRepository: HealthRepository {
    func requestPermission(completion: @escaping (Bool) -> Void) {
        completion(true)
    }

    func fetchToday(completion: @escaping (DailyHealthSummary) -> Void) {
        completion(.mock)
    }

    func fetchLast7Days(completion: @escaping ([DailyHealthSummary]) -> Void) {
        completion((0..<7).map {
            DailyHealthSummary(
                date: .now.addingTimeInterval(-86400 * Double($0)),
                steps: Int.random(in: 4000...11000),
                calories: Int.random(in: 300...800),
                goal: 10000
            )
        })
    }
}
