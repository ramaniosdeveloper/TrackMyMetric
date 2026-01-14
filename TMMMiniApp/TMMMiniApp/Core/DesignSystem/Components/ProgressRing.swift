//
//  ProgressRing.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct ProgressRing: View {
    let progress: Double        // 0.0 → 1.0
    let title: String

    var body: some View {
        VStack(spacing: AppSpacing.sm) {

            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 14)

                Circle()
                    .trim(from: 0, to: min(progress, 1.0))
                    .stroke(
                        AngularGradient(
                            gradient: Gradient(colors: [.green, .blue]),
                            center: .center
                        ),
                        style: StrokeStyle(
                            lineWidth: 14,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut(duration: 0.6), value: progress)

                Text("\(Int(progress * 100))%")
                    .font(.title.bold())
            }
            .frame(width: 160, height: 160)

            Text(title)
                .font(.headline)
        }
    }
}
