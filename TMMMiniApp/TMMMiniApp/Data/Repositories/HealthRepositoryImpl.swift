//
//  HealthRepositoryImpl.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

final class HealthRepositoryImpl: HealthRepository {

    private let provider: HealthRepository

    init(provider: HealthRepository = HealthKitManager()) {
        self.provider = provider
    }

    func requestPermission(completion: @escaping (Bool) -> Void) {
        provider.requestPermission(completion: completion)
    }

    func fetchToday(completion: @escaping (DailyHealthSummary) -> Void) {
        provider.fetchToday(completion: completion)
    }

    func fetchLast7Days(completion: @escaping ([DailyHealthSummary]) -> Void) {
        provider.fetchLast7Days(completion: completion)
    }
}
