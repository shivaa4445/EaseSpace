import SwiftUI

struct PDFImportView: View {

    @State private var selectedURL: URL?
    @State private var showPicker = false
    @State private var navigateToPDF = false

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Text("Open PDF Files")
                    .font(.largeTitle)
                    .bold()

                Button {
                    showPicker = true
                } label: {
                    MagneticButton(title: "Choose PDF", icon: "doc.richtext.fill")
                }

                Spacer()
            }
            .padding()
            .sheet(isPresented: $showPicker) {
                PDFPickerView(selectedURL: $selectedURL)
            }

            // ✅ Modern Auto Navigation
            .navigationDestination(isPresented: $navigateToPDF) {
                if let url = selectedURL {
                    PDFReaderView(url: url)
                        .navigationTitle("PDF Reader")
                }
            }

            // ✅ Modern onChange (iOS 17 safe)
            .onChange(of: selectedURL) { _, newValue in
                if newValue != nil {
                    navigateToPDF = true
                }
            }
        }
    }
}

#Preview {
    PDFImportView()
        .environmentObject(MotionManager())
}
