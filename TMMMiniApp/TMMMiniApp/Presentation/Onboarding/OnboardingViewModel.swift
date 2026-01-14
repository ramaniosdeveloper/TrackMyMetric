//
//  OnboardingViewModel.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import Foundation
import Combine

final class OnboardingViewModel: ObservableObject {

    enum State {
        case idle
        case limited
        case granted
    }

    @Published var state: State = .idle

    private let healthRepo: HealthRepository

    init(healthRepo: HealthRepository = HealthRepositoryImpl()) {
        self.healthRepo = healthRepo
    }

    func requestPermissions() {
        Haptics.medium()
        healthRepo.requestPermission { [weak self] success in
            DispatchQueue.main.async {
                self?.state = success ? .granted : .limited
            }
        }
    }
}

