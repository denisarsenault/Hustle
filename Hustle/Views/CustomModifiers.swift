//
//  CustomModifiers.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/21/25.
//

import SwiftUI

struct ProfileNameText: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: 32, weight: .bold))
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            .disableAutocorrection(true)
    }
}

extension View {
    func profileNameStyle() -> some View {
        self.modifier(ProfileNameText())
    }
}
