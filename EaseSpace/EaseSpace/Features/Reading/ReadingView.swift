import SwiftUI

struct ReadingView: View {

    var text: String
    @State private var fontSize: CGFloat = 22
    @State private var showControls = true
    @Environment(\.colorScheme) private var colorScheme

    var wordCount: Int {
        text.split(separator: " ").count
    }

    var readingMinutes: Int {
        max(1, wordCount / 200)
    }

    var body: some View {

        StabilizedScreen {

            VStack(spacing: 0) {

                // Reading stats badge
                if !text.isEmpty {
                    HStack(spacing: 16) {
                        Label("\(wordCount) words", systemImage: "text.alignleft")
                        Label("~\(readingMinutes) min read", systemImage: "clock")
                    }
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
                    .background(
                        Capsule()
                            .fill(Color(.secondarySystemBackground))
                    )
                    .padding(.top, 10)
                    .padding(.bottom, 6)
                }

                // Font size control
                if showControls {
                    HStack(spacing: 12) {

                        Image(systemName: "textformat.size.smaller")
                            .foregroundColor(.secondary)
                            .font(.system(size: 14))

                        Slider(value: $fontSize, in: 16...40, step: 1)
                            .tint(.accentColor)

                        Image(systemName: "textformat.size.larger")
                            .foregroundColor(.secondary)
                            .font(.system(size: 14))

                        Text("\(Int(fontSize))")
                            .font(.system(size: 13, weight: .semibold, design: .monospaced))
                            .foregroundColor(.accentColor)
                            .frame(width: 26)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.secondarySystemBackground))
                            .shadow(
                                color: colorScheme == .dark ? .black.opacity(0.3) : .black.opacity(0.05),
                                radius: 8, x: 0, y: 4
                            )
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                // Reading content
                ScrollView {
                    Text(text.isEmpty ? "No text to display.\nGo back and paste something to read." : text)
                        .font(.system(size: fontSize))
                        .foregroundColor(text.isEmpty ? .secondary : .primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .lineSpacing(fontSize * 0.35)
                }
                .background(Color(.systemBackground))
            }
            .background(Color(.systemBackground))
        }
        .navigationTitle("Reading Mode")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        showControls.toggle()
                    }
                } label: {
                    Image(systemName: showControls ? "textformat.size" : "textformat.size")
                        .symbolVariant(showControls ? .fill : .none)
                        .font(.system(size: 15, weight: .medium))
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReadingView(text: "EaseSpace makes reading and typing easier for everyone. The motion stabilization technology ensures your screen stays calm even when your hands aren't. EaseSpace is built with love for accessibility.")
            .environmentObject(MotionManager())
    }
}
