import SwiftUI

struct HomeReadingView: View {

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            Text("EaseSpace Reading")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.primary)

            Text("Import content and read steadily")
                .foregroundColor(.secondary)

            NavigationLink {
                PasteTextView()
            } label: {
                GlassCard(
                    title: "Paste & Read",
                    subtitle: "Read text from your clipboard",
                    icon: "doc.on.clipboard.fill",
                    iconColor: .blue
                )
            }

            NavigationLink {
                PDFImportView()
            } label: {
                GlassCard(
                    title: "Open PDF files",
                    subtitle: "Open any PDF from your phone",
                    icon: "doc.richtext.fill",
                    iconColor: .blue
                )
            }

            Spacer()
        }
        .padding()
        .background(Color(UIColor.systemBackground))
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        HomeReadingView()
    }
}
