//
//  DashboardView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct DashboardView: View {

    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        ScrollView {
            content
        }
        .onAppear {
            viewModel.load()
        }
    }

    // MARK: - Main Content
    private var content: some View {
        VStack(spacing: AppSpacing.md) {
            goalSection
            statsSection
            chartSection
            insightsSection
            simulateButton
        }
        .padding()
    }

    // MARK: - Sections

    private var goalSection: some View {
        ProgressRing(
            progress: viewModel.goalProgress,
            title: "Today's Goal"
        )
    }

    private var statsSection: some View {
        HStack(spacing: AppSpacing.md) {
            StatCard(title: "Steps", value: viewModel.steps)
            StatCard(title: "Calories", value: viewModel.calories)
        }
    }

    private var chartSection: some View {
        VStack(spacing: AppSpacing.sm) {
            ChartToggleView(selection: $viewModel.chartType)
            TrendChart(data: viewModel.weekData)
        }
    }


    private var insightsSection: some View {
        VStack(spacing: AppSpacing.sm) {
            InsightCard(text: viewModel.insight1)
            InsightCard(text: viewModel.insight2)
        }
    }

    private var simulateButton: some View {
        PrimaryButton(title: "Simulate Goal Reached") {
            viewModel.simulateGoal()
        }
    }
}



