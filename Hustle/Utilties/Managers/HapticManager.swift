//
//  HapticManager.swift
//  Hustle
//
//  Created by Denis Arsenault on 7/17/25.
//

import UIKit

/// Haptics are initiated from View Models,
/// which is why I'm not using the SwiftUI .sensoryFeedback modifier
struct HapticManager {
    static func playSuccess() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}
