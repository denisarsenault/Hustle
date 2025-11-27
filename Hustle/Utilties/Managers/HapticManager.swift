//
//  HapticManager.swift
//  DubDubGrub
//
//  Created by Sean Allen on 7/17/21.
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
