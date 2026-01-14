//
//  ChartToggleView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

enum ChartType: String, CaseIterable, Identifiable {
    case steps = "Steps"
    case calories = "Calories"

    var id: String { rawValue }
}

struct ChartToggleView: View {

    @Binding var selection: ChartType

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            ForEach(ChartType.allCases) { type in
                Button {
                    selection = type
                } label: {
                    Text(type.rawValue)
                        .font(AppTypography.caption)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, AppSpacing.sm)
                        .background(
                            selection == type
                            ? AppColors.primary
                            : AppColors.cardBackground
                        )
                        .foregroundColor(
                            selection == type ? .white : .primary
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(.horizontal, AppSpacing.sm)
    }
}
