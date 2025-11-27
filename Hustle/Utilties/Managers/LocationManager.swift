//
//  LocationManager.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/29/25.
//

import Foundation

@Observable
final class LocationManager {
    var locations: [DDGLocation] = []
    var selectedLocation: DDGLocation?
}
