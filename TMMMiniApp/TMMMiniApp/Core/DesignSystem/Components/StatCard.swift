//
//  StatCard.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct StatCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {

            Text(title)
                .font(AppTypography.caption)
                .foregroundColor(AppColors.secondaryText)

            Text(value)
                .font(AppTypography.title)
                .foregroundColor(.primary)

        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppSpacing.md)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
