//
//  Hustle.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/19/25.
//

import SwiftUI

@main
struct Hustle: App {
    
    @State var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            AppTabView().environment(locationManager)
        }
    }
}
