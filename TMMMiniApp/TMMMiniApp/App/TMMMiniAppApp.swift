//
//  TMMMiniAppApp.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

@main
struct TMMMiniApp: App {
    @StateObject private var rootVM = AppRootViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(rootVM)
        }
    }
}

