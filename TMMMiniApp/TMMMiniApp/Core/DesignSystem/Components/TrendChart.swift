//
//  TrendChart.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI
import Charts

struct TrendChart: View {
    let data: [DailyHealthSummary]

    var body: some View {
        CardView {
            VStack(alignment: .leading) {
                Text("7-Day Trend")
                    .font(AppTypography.headline)

                Chart {
                    ForEach(data, id: \.date) { item in
                        LineMark(
                            x: .value("Day", item.date, unit: .day),
                            y: .value("Steps", item.steps)
                        )
                        .interpolationMethod(.catmullRom)
                    }
                }
                .frame(height: 200)
            }
        }
    }
}
