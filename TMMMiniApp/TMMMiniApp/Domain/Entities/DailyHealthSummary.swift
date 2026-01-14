//
//  DailyHealthSummary.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import Foundation

struct DailyHealthSummary {
    let date: Date
    let steps: Int
    let calories: Int
    let goal: Int

    /// Progress towards daily step goal (0.0 – 1.0)
    var goalProgress: Double {
        guard goal > 0 else { return 0 }
        return min(Double(steps) / Double(goal), 1.0)
    }

    static let mock = DailyHealthSummary(
        date: Date(),
        steps: 7420,
        calories: 560,
        goal: 10000
    )
}

