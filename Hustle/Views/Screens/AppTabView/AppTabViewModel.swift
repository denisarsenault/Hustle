//
//  AppTabViewModel.swift
//  Hustle
//
//  Created by Denis Arsenault on 7/2/25.
//

import SwiftUI

extension AppTabView {
    /// Getting @AppStorage to work with @Observable is a workaround.
    /// That's why this was kept as an old ObservableObject
    final class AppTabViewModel: ObservableObject {
        @Published var isShowingOnboardView = false
        @AppStorage("hasSeenOnboardView") var hasSeenOnboardView = false {
            didSet { isShowingOnboardView = hasSeenOnboardView }
        }
        
        let kHasSeenOnboardView = "hasSeenOnboardView"
        
        func checkIfHasSeenOnboard() {
            if !hasSeenOnboardView { hasSeenOnboardView = true }
        }
    }
}

