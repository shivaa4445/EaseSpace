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
    @State private var isPressed = false

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
            Text(title)
                .font(.system(size: 16, weight: .bold))
        }
        .frame(height: 52)
        .frame(maxWidth: .infinity)
        .foregroundColor(.white)
        .background(
            LinearGradient(
                colors: [Color.blue, Color.purple],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: Color.blue.opacity(0.35), radius: 12, x: 0, y: 6)
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}

#Preview {
    VStack(spacing: 20) {
        MagneticButton(title: "Copy Text", icon: "doc.on.doc.fill")
        MagneticButton(title: "Start Reading", icon: "play.fill")
    }
    .padding()
}
