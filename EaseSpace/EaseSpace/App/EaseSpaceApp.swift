import SwiftUI

@main
struct EaseSpaceApp: App {
    @StateObject private var motion = MotionManager()

    init() {
        resetOnboardingIfNeeded()
    }

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environmentObject(motion)
        }
    }

    private func resetOnboardingIfNeeded() {
        #if DEBUG
        // Always reset in development so onboarding can be tested on every run
        UserDefaults.standard.set(false, forKey: "hasSeenOnboarding")
        #else
        // In production: reset only when app version changes (fresh install or update)
        let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let lastVersion = UserDefaults.standard.string(forKey: "lastLaunchVersion")
        if lastVersion != currentVersion {
            UserDefaults.standard.set(false, forKey: "hasSeenOnboarding")
            UserDefaults.standard.set(currentVersion, forKey: "lastLaunchVersion")
        }
        #endif
    }
}
