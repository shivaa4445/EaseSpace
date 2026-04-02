import SwiftUI
import PDFKit

struct PDFReaderView: UIViewRepresentable {

    var url: URL
    @EnvironmentObject var motion: MotionManager

    class Coordinator {
        var container = UIView()
        var pdfView = PDFView()
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> UIView {

        let container = context.coordinator.container
        let pdfView = context.coordinator.pdfView

        container.backgroundColor = .systemBackground

        pdfView.translatesAutoresizingMaskIntoConstraints = false
        pdfView.backgroundColor = .clear

        // ✅ Display setup
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.autoScales = true
        pdfView.displayBox = .mediaBox

        // ✅ Load document
        let accessed = url.startAccessingSecurityScopedResource()

        if let document = PDFDocument(url: url) {
            pdfView.document = document
        }

        if accessed {
            url.stopAccessingSecurityScopedResource()
        }

        container.addSubview(pdfView)

        NSLayoutConstraint.activate([
            pdfView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            pdfView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            pdfView.topAnchor.constraint(equalTo: container.topAnchor),
            pdfView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        // ✅ Configure zoom AFTER layout
        DispatchQueue.main.async {
            let fitScale = pdfView.scaleFactorForSizeToFit
            pdfView.minScaleFactor = fitScale
            pdfView.maxScaleFactor = 4.0
            pdfView.scaleFactor = fitScale
        }

        return container
    }

    func updateUIView(_ container: UIView, context: Context) {

        // 🔥 Stabilize OUTER container only
        let offsetX = -motion.offsetX * 0.35
        let offsetY = -motion.offsetY * 0.35

        UIView.animate(withDuration: 0.08) {
            container.transform = CGAffineTransform(
                translationX: offsetX,
                y: offsetY
            )
        }
    }
}
#Preview {

    let motion = MotionManager()

    if let url = Bundle.main.url(forResource: "sample", withExtension: "pdf") {
        PDFReaderView(url: url)
            .environmentObject(motion)
    } else {
        Text("PDF Not Found")
    }
}
