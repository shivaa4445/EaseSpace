import SwiftUI

struct ReadingView: View {

    var text: String
    @State private var fontSize: CGFloat = 24
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {

        StabilizedScreen {

            VStack(spacing: 20) {

                // 🔵 Font Size Control Card
                VStack(alignment: .leading, spacing: 10) {

                    Text("Font Size: \(Int(fontSize))")
                        .font(.subheadline)
                        .bold()
                        .foregroundColor(.primary)

                    Slider(value: $fontSize, in: 18...34, step: 1)
                        .tint(.accentColor)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color(.secondarySystemBackground))
                        .shadow(
                            color: colorScheme == .dark
                            ? .black.opacity(0.4)
                            : .black.opacity(0.06),
                            radius: 10,
                            x: 0,
                            y: 6
                        )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.primary.opacity(0.06),
                                lineWidth: 1)
                )

                // 🔵 Reading Text
                ScrollView {

                    Text(text.isEmpty ? "(No text)" : text)
                        .font(.system(size: fontSize))
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color(.secondarySystemBackground))
                                .shadow(
                                    color: colorScheme == .dark
                                    ? .black.opacity(0.4)
                                    : .black.opacity(0.06),
                                    radius: 12,
                                    x: 0,
                                    y: 6
                                )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(Color.primary.opacity(0.06),
                                        lineWidth: 1)
                        )
                }

                Spacer()
            }
            .padding()
            .background(Color(.systemBackground))
        }
        .navigationTitle("Reading Mode")
    }
}

#Preview {
    ReadingView(text: "EaseSpace Reading Demo")
        .environmentObject(MotionManager())
}
