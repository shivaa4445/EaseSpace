//  EaseKeyButton.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct EaseKeyButton: View {

    var key: String
    var wide: Bool = false
    var height: CGFloat = 50
    var action: () -> Void

    @State private var pressed = false

    var body: some View {

        Button {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            pressed = true

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                pressed = false
            }

            action()
        } label: {
            Text(key)
                .font(.system(size: 18, weight: .bold))
                .frame(maxWidth: wide ? 180 : .infinity)
                .frame(height: height)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 2)
        }
        .frame(height: height) // 🔥 important: locks outer height
        .scaleEffect(pressed ? 1.06 : 1.0)
        .animation(.spring(response: 0.25, dampingFraction: 0.7), value: pressed)
    }
}
#Preview {
    EaseKeyButton(key: "A") {}
        .padding()
}
