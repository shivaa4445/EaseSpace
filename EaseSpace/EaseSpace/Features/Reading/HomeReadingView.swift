import SwiftUI

struct HomeReadingView: View {

    @State private var goToPaste = false
    @State private var goToPDF = false

    var body: some View {

        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                // Hero Header
                VStack(alignment: .leading, spacing: 6) {
                    Text("Good to see you! 👋")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)

                    Text("What would you\nlike to read today?")
                        .font(.system(size: 30, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                        .lineSpacing(2)
                }
                .padding(.top, 8)

                // Section Label
                Text("Choose a Source")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                    .kerning(0.6)

                // Cards
                VStack(spacing: 14) {

                    Button { goToPaste = true } label: {
                        GlassCard(
                            title: "Paste & Read",
                            subtitle: "Read text from your clipboard or type it in",
                            icon: "doc.on.clipboard.fill",
                            iconColor: .blue
                        )
                    }
                    .buttonStyle(.plain)

                    Button { goToPDF = true } label: {
                        GlassCard(
                            title: "Open PDF",
                            subtitle: "Pick any PDF from your Files app",
                            icon: "doc.richtext.fill",
                            iconColor: .purple
                        )
                    }
                    .buttonStyle(.plain)
                }

                Spacer(minLength: 20)
            }
            .padding(.horizontal, 20)
        }
        .navigationTitle("Reading")
        .navigationBarTitleDisplayMode(.large)
        .background(Color(UIColor.systemBackground))
        .navigationDestination(isPresented: $goToPaste) {
            PasteTextView()
        }
        .navigationDestination(isPresented: $goToPDF) {
            PDFImportView()
        }
    }
}

#Preview {
    NavigationStack {
        HomeReadingView()
    }
}
