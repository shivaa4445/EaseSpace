//
//  TypingView.swift
//  EaseSpace
//

import SwiftUI

struct TypingView: View {

    @State private var typedText = ""
    @State private var showShareSheet = false
    @StateObject private var keyboardSettings = KeyboardSettings()

    var wordCount: Int {
        typedText.split(separator: " ").count
    }

    var body: some View {

        VStack(spacing: 0) {

            // Stats row
            HStack(spacing: 18) {
                Label("\(typedText.count)", systemImage: "character.cursor.ibeam")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                Label("\(wordCount)", systemImage: "text.word.spacing")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 6)

            // Text Preview Area
            ScrollView {
                Text(typedText.isEmpty
                     ? "Start typing with the keyboard below..."
                     : typedText)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(typedText.isEmpty ? .secondary.opacity(0.6) : .primary)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .padding(16)
                    .lineSpacing(4)
            }
            .frame(maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(UIColor.secondarySystemBackground))
                    .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 3)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(Color.primary.opacity(0.07), lineWidth: 1)
            )
            .padding(.horizontal, 16)
            .padding(.bottom, 8)

            AdaptiveKeyboardView(text: $typedText, settings: keyboardSettings)
        }
        .background(Color(UIColor.systemBackground).ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {

            ToolbarItem(placement: .principal) {
                Text("EaseType")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button {
                        showShareSheet = true
                    } label: {
                        Label("Share Text", systemImage: "square.and.arrow.up")
                    }
                    .disabled(typedText.isEmpty)

                    Button {
                        UIPasteboard.general.string = typedText
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } label: {
                        Label("Copy Text", systemImage: "doc.on.doc")
                    }
                    .disabled(typedText.isEmpty)

                    Divider()

                    Button(role: .destructive) {
                        typedText = ""
                    } label: {
                        Label("Clear All", systemImage: "trash")
                    }
                    .disabled(typedText.isEmpty)

                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.system(size: 18, weight: .medium))
                }
            }
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: [typedText])
        }
    }
}

#Preview {
    NavigationStack {
        StabilizedScreen {
            TypingView()
        }
        .environmentObject(MotionManager())
    }
}
