//
//  InsightCard.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct InsightCard: View {
    let text: String

    var body: some View {
        CardView {
            HStack(alignment: .top, spacing: AppSpacing.sm) {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.yellow)

                Text(text)
                    .font(AppTypography.body)
                    .foregroundColor(.primary)
            }
        }
    }
}
