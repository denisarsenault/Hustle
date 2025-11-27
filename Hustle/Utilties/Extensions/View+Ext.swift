//
//  View+Ext.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/21/25.
//

import SwiftUI

extension View {
    func embedInScrollView() -> some View {
        GeometryReader { geometry in
            ScrollView {
                self.frame(minHeight: geometry.size.height, maxHeight: .infinity)
            }
        }
    }
}
