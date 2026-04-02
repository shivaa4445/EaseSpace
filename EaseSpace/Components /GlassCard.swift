//
//  GlassCard.swift
//  EaseSpace
//

import SwiftUI

struct GlassCard: View {

    var title: String
    var subtitle: String
    var icon: String
    var iconColor: Color

    var body: some View {

        VStack(spacing: 14) {

            // Icon Background
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 65, height: 65)

                Image(systemName: icon)
                    .font(.system(size: 26))
                    .foregroundColor(iconColor)
            }

            // Title
            Text(title)
                .font(.title3)
                .bold()
                .foregroundColor(.primary)

            // Subtitle
            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(UIColor.secondarySystemBackground))
                .shadow(
                    color: Color.black.opacity(0.06),
                    radius: 10,
                    x: 0,
                    y: 6
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.blue.opacity(0.25), lineWidth: 1)
        )
    }
}
