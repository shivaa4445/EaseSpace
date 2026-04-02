import SwiftUI

struct OnboardingView: View {

    @State private var currentPage = 0
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {

        TabView(selection: $currentPage) {

            // MARK: - Smart Reading
            OnboardPageView(
                image: "book.fill",
                title: "Smart Reading",
                description: "Import your text or PDFs and read steadily with adjustable font size, smooth zoom, and motion stabilization"
            )
            .tag(0)

            // MARK: - Smart Typing
            OnboardPageView(
                image: "keyboard.fill",
                title: "Smart Typing",
                description: "A customized keyboard with built-in motion filtering helps prevent accidental taps, supports more precise typing, and lets you share your text anywhere"
            )
            .tag(1)
        }
        .tabViewStyle(.page(indexDisplayMode: .automatic))
        .background(Color(.systemBackground))
        .safeAreaInset(edge: .bottom) {

            VStack(spacing: 20) {

                Button(action: {
                    if currentPage == 1 {
                        hasSeenOnboarding = true
                    } else {
                        withAnimation(.easeInOut) {
                            currentPage += 1
                        }
                    }
                }) {

                    Text(currentPage == 1 ? "Get Started" : "Continue")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color.accentColor)
                        )
                }
                .padding(.horizontal, 28)

            }
            .padding(.bottom, 60)   // 👈 Controls how high button sits
            .background(Color(.systemBackground).ignoresSafeArea())
        }
    }
}

struct OnboardPageView: View {

    var image: String
    var title: String
    var description: String
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {

        VStack(spacing: 32) {

            Spacer()

            // Icon Circle
            Image(systemName: image)
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
                .foregroundColor(.accentColor)
                .padding(28)
                .background(
                    Circle()
                        .fill(Color(.secondarySystemBackground))
                )

            VStack(spacing: 14) {

                Text(title)
                    .font(.title)
                    .bold()
                    .foregroundColor(.primary)

                Text(description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 36)
            }

            Spacer()
        }
        .background(Color(.systemBackground))
    }
}

#Preview("Light Mode") {
    OnboardingView()
        .preferredColorScheme(.light)
}

#Preview("Dark Mode") {
    OnboardingView()
        .preferredColorScheme(.dark)
}
