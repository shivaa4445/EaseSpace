import SwiftUI

struct PasteTextView: View {

    @State private var inputText = ""
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {

        StabilizedScreen {

            VStack(spacing: 24) {

                Text("Paste Your Text")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.primary)

                ZStack {

                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(.secondarySystemBackground))
                        .shadow(
                            color: colorScheme == .dark
                            ? .black.opacity(0.4)
                            : .black.opacity(0.06),
                            radius: 10,
                            x: 0,
                            y: 6
                        )

                    TextEditor(text: $inputText)
                        .padding(16)
                        .background(Color.clear)
                        .scrollContentBackground(.hidden)
                }
                .frame(width: 350, height: 220)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(
                            inputText.isEmpty
                            ? Color.accentColor.opacity(0.25)
                            : Color.accentColor.opacity(0.6),
                            lineWidth: 1.5
                        )
                )

                NavigationLink {
                    ReadingView(text: inputText)
                } label: {
                    MagneticButton(
                        title: "Start Reading",
                        icon: "play.fill"
                    )
                    .frame(width: 350)
                }

                Spacer()
            }
            .padding()
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .background(Color(.systemBackground))
        }
    }
}
#Preview {
    PasteTextView()
        .environmentObject(MotionManager())
}
