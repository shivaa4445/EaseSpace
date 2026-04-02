//
//  ContentView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//
//  NOTE: This file is not used in the main app flow.
//  The app entry point is EaseSpaceApp → SplashView → OnboardingView / MainTabView.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var motion = MotionManager()

    var body: some View {
        SplashView()
            .environmentObject(motion)
    }
}

#Preview {
    ContentView()
}
