//
//  FetchTodayHealthUseCase.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

final class FetchTodayHealthUseCase {

    private let repository: HealthRepository

    init(repository: HealthRepository = HealthRepositoryImpl()) {
        self.repository = repository
    }

    func execute(completion: @escaping (DailyHealthSummary) -> Void) {
        repository.fetchToday(completion: completion)
    }
}
