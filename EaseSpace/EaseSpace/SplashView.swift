import SwiftUI

struct SplashView: View {

    @State private var goNext = false
    @State private var fadeIn = false
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {

        ZStack {
            Color(UIColor.systemBackground)
                .ignoresSafeArea()

            if goNext {

                if hasSeenOnboarding {
                    MainTabView()
                        .transition(.opacity)
                } else {
                    OnboardingView()
                        .transition(.opacity)
                }

            } else {

                VStack(spacing: 22) {

                    Image("applogo 1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 32))
                        .shadow(color: Color.black.opacity(0.08),
                                radius: 12,
                                x: 0,
                                y: 6)
                        .scaleEffect(fadeIn ? 1 : 0.92)
                        .opacity(fadeIn ? 1 : 0)

                    Text("EaseSpace")
                        .font(.largeTitle.weight(.bold))
                        .foregroundColor(.primary)
                        .opacity(fadeIn ? 1 : 0)

                    Text("A calm space for reading and typing.")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 30)
                        .opacity(fadeIn ? 1 : 0)
                }
            }
        }
        .onAppear {

            withAnimation(.easeOut(duration: 0.6)) {
                fadeIn = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                withAnimation(.easeInOut(duration: 0.4)) {
                    goNext = true
                }
            }
        }
    }
}

#Preview {
    SplashView()
        .environmentObject(MotionManager())
}
