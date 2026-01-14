//
//  LimitedModeView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct LimitedModeView: View {

    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: AppSpacing.md) {

            Image(systemName: "lock.slash")
                .font(.largeTitle)
                .foregroundColor(AppColors.error)

            Text("Limited Mode")
                .font(AppTypography.title)

            Text("Health access is required to show your steps and calories. You can continue in limited mode or retry permission.")
                .font(AppTypography.body)
                .foregroundColor(AppColors.secondaryText)
                .multilineTextAlignment(.center)

            PrimaryButton(title: "Retry") {
                retryAction()
            }
        }
        .padding()
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
