//
//  EaseSpaceApp.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

@main
struct EaseSpaceApp: App {
    @StateObject private var motion = MotionManager()

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environmentObject(motion)
        }
    }
}
