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

        HStack(spacing: 18) {

            // Icon Background
            ZStack {
                LinearGradient(
                    colors: [iconColor.opacity(0.25), iconColor.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(iconColor)
            }

            // Text
            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.primary)

                Text(subtitle)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.secondary.opacity(0.6))
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, minHeight: 88)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(UIColor.secondarySystemBackground))
                .shadow(
                    color: Color.black.opacity(0.07),
                    radius: 12,
                    x: 0,
                    y: 4
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color.primary.opacity(0.06), lineWidth: 1)
        )

    }
}

#Preview {
    VStack(spacing: 16) {
        GlassCard(title: "Paste & Read", subtitle: "Read text from your clipboard", icon: "doc.on.clipboard.fill", iconColor: .blue)
        GlassCard(title: "Open PDF Files", subtitle: "Open any PDF from your phone", icon: "doc.richtext.fill", iconColor: .purple)
    }
    .padding()
}
