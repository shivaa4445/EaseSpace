//
//  KeyboardSettings.swift
//  EaseSpace
//

import SwiftUI
import Combine

class KeyboardSettings: ObservableObject {
    
    @Published var tremorSensitivity: Double = 25
    @Published var dynamicSpacing: Bool = true
    @Published var hapticEnabled: Bool = true
    @Published var doubleTapFilter: Bool = true
    
    private var lastTapTime: Date = Date()
    private let doubleTapThreshold: TimeInterval = 0.3
    
    var adaptiveKeyHeight: CGFloat {
        let baseHeight: CGFloat = 45
        let multiplier = tremorSensitivity / 25.0
        return baseHeight * multiplier
    }
    
    var keySpacing: CGFloat {
        dynamicSpacing ? 8 : 6
    }
    
    func shouldRegisterTap() -> Bool {
        guard doubleTapFilter else { return true }
        
        let now = Date()
        let timeSinceLastTap = now.timeIntervalSince(lastTapTime)
        
        if timeSinceLastTap < doubleTapThreshold {
            return false
        }
        
        lastTapTime = now
        return true
    }
    
    func triggerHaptic(style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        guard hapticEnabled else { return }
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}
