//
//  Hustle.swift
//  DubDubGrub
//
//  Created by Sean Allen on 5/19/21.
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
