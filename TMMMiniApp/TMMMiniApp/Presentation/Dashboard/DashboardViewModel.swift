//
//  DashboardViewModel.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import Foundation
import Combine

final class DashboardViewModel: ObservableObject {

    // MARK: - UI State
    @Published var steps: String = "--"
    @Published var calories: String = "--"
    @Published var goalProgress: Double = 0.0

    @Published private(set) var weekData: [DailyHealthSummary] = []
    @Published var chartType: ChartType = .steps {
        didSet {
            updateChartData()
        }
    }

    @Published var insight1: String = ""
    @Published var insight2: String = ""

    // MARK: - Private
    private var allWeekData: [DailyHealthSummary] = []

    // MARK: - Use Cases
    private let fetchTodayUseCase: FetchTodayHealthUseCase
    private let fetchWeeklyUseCase: FetchWeeklyTrendUseCase

    // MARK: - Init
    init(
        fetchTodayUseCase: FetchTodayHealthUseCase = FetchTodayHealthUseCase(),
        fetchWeeklyUseCase: FetchWeeklyTrendUseCase = FetchWeeklyTrendUseCase()
    ) {
        self.fetchTodayUseCase = fetchTodayUseCase
        self.fetchWeeklyUseCase = fetchWeeklyUseCase
    }

    // MARK: - Load Data
    func load() {
        fetchTodayUseCase.execute { [weak self] summary in
            DispatchQueue.main.async {
                self?.steps = "\(summary.steps)"
                self?.calories = "\(Int(summary.calories))"
                self?.goalProgress = summary.goalProgress
            }
        }

        fetchWeeklyUseCase.execute { [weak self] data in
            DispatchQueue.main.async {
                self?.allWeekData = data
                self?.updateChartData()
                self?.computeInsights(from: data)
            }
        }
    }

    // MARK: - Chart Logic (REAL FIX)
    private func updateChartData() {
        switch chartType {
        case .steps:
            weekData = allWeekData
        case .calories:
            weekData = allWeekData.map {
                DailyHealthSummary(
                    date: $0.date,
                    steps: 0,
                    calories: $0.calories,
                    goal: Int($0.goalProgress)
                )
            }
        }
    }

    // MARK: - Simulate Goal
    func simulateGoal() {
        goalProgress = 1.0
        Haptics.success()
    }

    // MARK: - Insights
    private func computeInsights(from data: [DailyHealthSummary]) {
        guard !data.isEmpty else {
            insight1 = ""
            insight2 = ""
            return
        }

        let bestDay = data.max { $0.steps < $1.steps }
        let avgSteps = data.map { $0.steps }.reduce(0, +) / data.count

        insight1 = "Best day this week: \(bestDay?.steps ?? 0) steps"
        insight2 = "7-day average: \(avgSteps) steps"
    }
}

