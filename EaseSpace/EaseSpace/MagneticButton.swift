//
//  MagneticButton.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//
import SwiftUI

struct MagneticButton: View {

    var title: String
    var icon: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
            Text(title).bold()
        }
        .frame(height: 50)
        .frame(maxWidth: .infinity)
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(14)
    }
}
#Preview {
    MagneticButton(title: "Copy Text", icon: "doc.on.doc.fill")
}
