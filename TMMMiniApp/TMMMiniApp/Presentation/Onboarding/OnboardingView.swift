//
//  OnboardingView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct OnboardingView: View {

    @EnvironmentObject private var rootVM: AppRootViewModel
    @StateObject private var viewModel = OnboardingViewModel()

    var body: some View {
        VStack(spacing: 24) {

            Text("TMM Mini")
                .font(.largeTitle)
                .bold()

            Text("Track steps, calories, and nutrition")
                .multilineTextAlignment(.center)

            PrimaryButton(title: "Connect Health") {
                viewModel.requestPermissions()
            }

            if viewModel.state == .limited {
                Text("Limited mode: Health access not granted")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .onChange(of: viewModel.state) { newState in
            if newState == .granted {
                rootVM.state = .main
            }
        }
    }
}
