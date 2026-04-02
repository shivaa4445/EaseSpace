import SwiftUI

struct PasteTextView: View {

    @State private var inputText = ""
    @State private var charCount = 0
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {

        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // Header
                VStack(alignment: .leading, spacing: 6) {
                    Text("Paste Your Text")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)

                    Text("Type, paste, or edit your content below")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.secondary)
                }

                // Text Editor Card
                VStack(alignment: .trailing, spacing: 8) {

                    ZStack(alignment: .topLeading) {

                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color(.secondarySystemBackground))
                            .shadow(
                                color: colorScheme == .dark
                                ? .black.opacity(0.4)
                                : .black.opacity(0.06),
                                radius: 10, x: 0, y: 6
                            )

                        if inputText.isEmpty {
                            Text("Paste or type your text here...")
                                .font(.system(size: 16))
                                .foregroundColor(.secondary.opacity(0.7))
                                .padding(20)
                                .allowsHitTesting(false)
                        }

                        TextEditor(text: $inputText)
                            .font(.system(size: 16))
                            .padding(14)
                            .frame(minHeight: 200)
                            .background(Color.clear)
                            .scrollContentBackground(.hidden)
                            .onChange(of: inputText) { _, newVal in
                                charCount = newVal.count
                            }
                    }
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(
                                inputText.isEmpty
                                ? Color.accentColor.opacity(0.2)
                                : Color.accentColor.opacity(0.55),
                                lineWidth: 1.5
                            )
                    )

                    // Character count & Paste button row
                    HStack {
                        Button {
                            if let str = UIPasteboard.general.string {
                                inputText = str
                            }
                        } label: {
                            Label("Paste from Clipboard", systemImage: "doc.on.clipboard")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.accentColor)
                        }

                        Spacer()

                        Text("\(charCount) characters")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal, 4)
                }

                // Start Reading Button
                NavigationLink {
                    ReadingView(text: inputText)
                } label: {
                    MagneticButton(
                        title: "Start Reading",
                        icon: "play.fill"
                    )
                }
                .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .opacity(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.5 : 1)

                Spacer(minLength: 20)
            }
            .padding(20)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .background(Color(.systemBackground))
        .navigationTitle("Paste & Read")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PasteTextView()
            .environmentObject(MotionManager())
    }
}
