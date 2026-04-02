import SwiftUI

struct SplashView: View {

    @State private var goNext = false
    @State private var fadeIn = false
    @State private var pulse = false
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {

        ZStack {
            // Subtle gradient background
            LinearGradient(
                colors: [
                    Color(UIColor.systemBackground),
                    Color.blue.opacity(0.04),
                    Color.purple.opacity(0.06)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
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

                VStack(spacing: 0) {

                    Spacer()

                    // Logo with pulse ring
                    ZStack {
                        // Outer pulse ring
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.15)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .frame(width: 220, height: 220)
                            .scaleEffect(pulse ? 1.12 : 1.0)
                            .opacity(pulse ? 0 : 0.6)
                            .animation(
                                .easeOut(duration: 1.6).repeatForever(autoreverses: false),
                                value: pulse
                            )

                        Image("applogo 1")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 130, height: 130)
                            .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                            .shadow(color: Color.blue.opacity(0.2), radius: 20, x: 0, y: 10)
                            .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
                            .scaleEffect(fadeIn ? 1 : 0.88)
                            .opacity(fadeIn ? 1 : 0)
                    }
                    .padding(.bottom, 32)

                    // App Name
                    Text("EaseSpace")
                        .font(.system(size: 38, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                        .opacity(fadeIn ? 1 : 0)
                        .offset(y: fadeIn ? 0 : 8)

                    // Tagline
                    Text("A calm space for reading and typing.")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                        .padding(.top, 10)
                        .opacity(fadeIn ? 1 : 0)
                        .offset(y: fadeIn ? 0 : 8)

                    Spacer()

                    // Loading indicator
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .secondary))
                        .scaleEffect(0.8)
                        .opacity(fadeIn ? 0.5 : 0)
                        .padding(.bottom, 56)
                }
            }
        }
        .onAppear {

            withAnimation(.spring(response: 0.7, dampingFraction: 0.75)) {
                fadeIn = true
            }

            // Start pulse after logo appears
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                pulse = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation(.easeInOut(duration: 0.45)) {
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
