//
//  LocationManager.swift
//  DubDubGrub
//
//  Created by Sean Allen on 5/29/21.
//

import Foundation

@Observable
final class LocationManager {
    var locations: [DDGLocation] = []
    var selectedLocation: DDGLocation?
}
