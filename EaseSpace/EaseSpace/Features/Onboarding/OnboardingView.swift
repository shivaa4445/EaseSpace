import SwiftUI

struct OnboardingView: View {

    @State private var currentPage = 0
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    private let pages: [OnboardPage] = [
        OnboardPage(
            icon: "text.magnifyingglass",
            iconColor: Color.blue,
            iconColor2: Color.cyan,
            title: "Smart Reading",
            description: "Import your text or PDFs and read steadily with adjustable font size, smooth zoom, and motion stabilization."
        ),
        OnboardPage(
            icon: "keyboard.fill",
            iconColor: Color.purple,
            iconColor2: Color.pink,
            title: "Smart Typing",
            description: "A customized keyboard with built-in motion filtering prevents accidental taps and lets you share your text anywhere."
        ),
        OnboardPage(
            icon: "gyroscope",
            iconColor: Color.orange,
            iconColor2: Color.yellow,
            title: "Motion Stabilized",
            description: "EaseSpace uses your device's gyroscope to automatically stabilize the screen — designed for users with hand tremors."
        )
    ]

    var body: some View {

        ZStack {

            // Animated background gradient matching current page
            LinearGradient(
                colors: [
                    pages[currentPage].iconColor.opacity(0.08),
                    Color(UIColor.systemBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.5), value: currentPage)

            VStack {

                // Skip button
                HStack {
                    Spacer()
                    if currentPage < pages.count - 1 {
                        Button("Skip") {
                            withAnimation(.easeInOut) {
                                currentPage = pages.count - 1
                            }
                        }
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.secondary)
                        .padding(.trailing, 24)
                        .padding(.top, 16)
                    } else {
                        Color.clear.frame(height: 44).padding(.top, 16)
                    }
                }

                // Page content
                TabView(selection: $currentPage) {
                    ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                        OnboardPageView(page: page)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: currentPage)

                // Page dots
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { i in
                        Capsule()
                            .fill(i == currentPage
                                  ? pages[currentPage].iconColor
                                  : Color.secondary.opacity(0.3))
                            .frame(width: i == currentPage ? 22 : 8, height: 8)
                            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: currentPage)
                    }
                }
                .padding(.bottom, 20)

                // CTA Button
                Button(action: {
                    if currentPage == pages.count - 1 {
                        hasSeenOnboarding = true
                    } else {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                            currentPage += 1
                        }
                    }
                }) {
                    HStack(spacing: 10) {
                        Text(currentPage == pages.count - 1 ? "Get Started" : "Continue")
                            .font(.system(size: 17, weight: .bold))
                        Image(systemName: currentPage == pages.count - 1 ? "checkmark" : "arrow.right")
                            .font(.system(size: 14, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        LinearGradient(
                            colors: [pages[currentPage].iconColor, pages[currentPage].iconColor2],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .shadow(color: pages[currentPage].iconColor.opacity(0.4), radius: 12, x: 0, y: 6)
                    .animation(.easeInOut(duration: 0.35), value: currentPage)
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 52)
            }
        }
    }
}

// MARK: - Data Model
struct OnboardPage {
    let icon: String
    let iconColor: Color
    let iconColor2: Color
    let title: String
    let description: String
}

// MARK: - Page View
struct OnboardPageView: View {

    let page: OnboardPage
    @State private var appeared = false

    var body: some View {

        VStack(spacing: 32) {

            Spacer()

            // Icon
            ZStack {
                LinearGradient(
                    colors: [page.iconColor.opacity(0.2), page.iconColor2.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(width: 120, height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))

                Image(systemName: page.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 52, height: 52)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [page.iconColor, page.iconColor2],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            .scaleEffect(appeared ? 1.0 : 0.75)
            .opacity(appeared ? 1 : 0)

            VStack(spacing: 14) {

                Text(page.title)
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)

                Text(page.description)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 36)
                    .lineSpacing(4)
            }
            .opacity(appeared ? 1 : 0)
            .offset(y: appeared ? 0 : 12)

            Spacer()
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.75)) {
                appeared = true
            }
        }
        .onDisappear {
            appeared = false
        }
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
