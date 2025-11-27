//
//  AppTabView.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/19/25.
//

import SwiftUI

struct AppTabView: View {
    
    @StateObject private var viewModel = AppTabViewModel()

    var body: some View {
        TabView {
            Tab("Map", systemImage: "map") {
                LocationMapView()
            }

            Tab("Locations", systemImage: "building") {
                LocationListView()
            }

            Tab("Profile", systemImage: "person") {
                NavigationStack { ProfileView() }
            }
        }
        .task {
            try? await CloudKitManager.shared.getUserRecord()
            viewModel.checkIfHasSeenOnboard()
        }
        .sheet(isPresented: $viewModel.isShowingOnboardView) {
            OnboardView()
        }
    }
}

#Preview {
    AppTabView()
}
