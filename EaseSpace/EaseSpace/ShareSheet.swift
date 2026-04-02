//
//  ShareSheet.swift
//  EaseSpace
//
//  Created by GU on 24/02/26.
//

import SwiftUI

struct ShareSheet: UIViewControllerRepresentable {

    var items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
