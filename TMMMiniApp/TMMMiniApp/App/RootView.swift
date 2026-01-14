//
//  RootView.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var rootVM: AppRootViewModel

    var body: some View {
        switch rootVM.state {
        case .onboarding:
            OnboardingView()
        case .main:
            MainTabView()
        }
    }
}
