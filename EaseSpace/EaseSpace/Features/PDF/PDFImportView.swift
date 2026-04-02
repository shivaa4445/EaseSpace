import SwiftUI

struct PDFImportView: View {

    @State private var selectedURL: URL?
    @State private var showPicker = false
    @State private var navigateToPDF = false

    var body: some View {

        VStack(spacing: 0) {

            Spacer()

            VStack(spacing: 24) {

                // Icon
                ZStack {
                    LinearGradient(
                        colors: [Color.purple.opacity(0.2), Color.pink.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(width: 110, height: 110)
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))

                    Image(systemName: "doc.richtext.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.purple, .pink],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }

                VStack(spacing: 8) {
                    Text("Open a PDF")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)

                    Text("Choose any PDF from your Files app.\nIt will open in motion-stabilized reading mode.")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(3)
                        .padding(.horizontal, 20)
                }

                Button {
                    showPicker = true
                } label: {
                    MagneticButton(title: "Choose PDF", icon: "folder.fill")
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 32)
            }

            Spacer()
        }
        .sheet(isPresented: $showPicker) {
            PDFPickerView(selectedURL: $selectedURL)
        }
        .navigationDestination(isPresented: $navigateToPDF) {
            if let url = selectedURL {
                MotionPDFView(url: url)
                    .navigationTitle("PDF Reader")
                    .navigationBarTitleDisplayMode(.inline)
            }
        }
        .onChange(of: selectedURL) { _, newValue in
            guard newValue != nil else { return }
            // Wait for sheet to fully dismiss before pushing navigation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                navigateToPDF = true
            }
        }
        .navigationTitle("Open PDF")
        .navigationBarTitleDisplayMode(.large)
        .background(Color(UIColor.systemBackground))
    }
}

#Preview {
    NavigationStack {
        PDFImportView()
            .environmentObject(MotionManager())
    }
}
