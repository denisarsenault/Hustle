//
//  OnboardView.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/31/25.
//

import SwiftUI

struct OnboardView: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            VStack {
                LogoView(frameWidth: 250).padding(.bottom)

                VStack(alignment: .leading, spacing: 32) {
                    OnboardInfoView(imageName: "building.2.crop.circle",
                                    title: "Restaurant Locations",
                                    description: "Find places to dine around the convention center")

                    OnboardInfoView(imageName: "checkmark.circle",
                                    title: "Check In",
                                    description: "Let other iOS Devs know where you are")

                    OnboardInfoView(imageName: "person.2.circle",
                                    title: "Find Friends",
                                    description: "See where other iOS Devs are and join the party")
                }
                .padding(.horizontal, 40)
            }
            .toolbar {
                ToolbarItem {
                    Button(role: .close) { dismiss() }
                }
            }
        }
    }
}

#Preview {
    OnboardView()
}

fileprivate struct OnboardInfoView: View {
    
    var imageName: String
    var title: String
    var description: String
    
    var body: some View {
        HStack(spacing: 26) {
            Image(systemName: imageName )
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(.brandPrimary)

            VStack(alignment: .leading, spacing: 4) {
                Text(title).bold()
                Text(description)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)
            }
        }
    }
}
