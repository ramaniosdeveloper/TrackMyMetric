//
//  HealthRepository.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//


protocol HealthRepository {
    func requestPermission(completion: @escaping (Bool) -> Void)
    func fetchToday(completion: @escaping (DailyHealthSummary) -> Void)
    func fetchLast7Days(completion: @escaping ([DailyHealthSummary]) -> Void)
}
