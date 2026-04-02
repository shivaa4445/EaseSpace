//
//  PDFPickerView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct PDFPickerView: UIViewControllerRepresentable {

    @Binding var selectedURL: URL?

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {

        let picker = UIDocumentPickerViewController(
            forOpeningContentTypes: [UTType.pdf]
        )

        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(
        _ uiViewController: UIDocumentPickerViewController,
        context: Context
    ) { }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UIDocumentPickerDelegate {

        var parent: PDFPickerView

        init(_ parent: PDFPickerView) {
            self.parent = parent
        }

        func documentPicker(
            _ controller: UIDocumentPickerViewController,
            didPickDocumentsAt urls: [URL]
        ) {
            parent.selectedURL = urls.first
        }
    }
}



#Preview {
    PDFPickerView(selectedURL: .constant(nil))
}
