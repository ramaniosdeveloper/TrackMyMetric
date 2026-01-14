//
//  AppRootViewModel.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import Foundation
import Combine

final class AppRootViewModel: ObservableObject {
    enum AppState {
        case onboarding
        case main
    }

    @Published var state: AppState = .onboarding
}
