//import SwiftUI
//
//struct TypingView: View {
//
//    @State private var typedText = ""
//    @State private var showNumbers = false
//
//    let letterKeys: [[String]] = [
//        ["Q","W","E","R","T","Y","U"],
//        ["A","S","D","F","G","H","J"],
//        ["Z","X","C","V","B","N","M"],
//        ["I","K","L","O","P"]
//    ]
//
//    let numberKeys: [[String]] = [
//        ["1","2","3","4","5","6","7"],
//        ["8","9","0","+","-","×","÷"],
//        ["!","@","#","$","%","^","&"],
//        ["(",")",".",",","?","!","'"]
//    ]
//
//    var currentKeys: [[String]] {
//        showNumbers ? numberKeys : letterKeys
//    }
//
//    var body: some View {
//
//        VStack(spacing: 14) {
//
//            // Output Box
//            Text(typedText.isEmpty ? "Start typing..." : typedText)
//                .font(.system(size: 18))
//                .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
//                .padding()
//                .background(Color.white)
//                .cornerRadius(18)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 18)
//                        .stroke(Color.blue.opacity(0.25), lineWidth: 1)
//                )
//
//            // Buttons Row
//            HStack(spacing: 12) {
//
//                Button {
//                    UIPasteboard.general.string = typedText
//                } label: {
//                    Text("Copy")
//                        .frame(maxWidth: .infinity)
//                        .frame(height: 44)
//                        .background(Color.blue)
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//
//                Button {
//                    typedText = ""
//                } label: {
//                    Text("Clear")
//                        .frame(maxWidth: .infinity)
//                        .frame(height: 44)
//                        .background(Color.red)
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//
//                Button {
//                    showNumbers.toggle()
//                } label: {
//                    Text(showNumbers ? "ABC" : "123")
//                        .frame(width: 70, height: 44)
//                        .background(Color.orange)
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//            }
//
//            // Keyboard
//            VStack(spacing: 8) {
//
//                ForEach(currentKeys, id: \.self) { row in
//                    HStack(spacing: 8) {
//                        ForEach(row, id: \.self) { key in
//                            EaseKeyButton(key: key, height: 50) {
//                                typedText.append(key)
//                            }
//                        }
//                    }
//                }
//
//                HStack(spacing: 8) {
//
//                    EaseKeyButton(key: "Space", wide: true, height: 50) {
//                        typedText.append(" ")
//                    }
//
//                    EaseKeyButton(key: "⌫", height: 50) {
//                        if !typedText.isEmpty {
//                            typedText.removeLast()
//                        }
//                    }
//                }
//            }
//
//            Spacer()
//        }
//        .padding()
//        .ignoresSafeArea(.keyboard, edges: .bottom)
//        .appBackground()
//        .navigationBarTitleDisplayMode(.inline)
//        .toolbar {
//            ToolbarItem(placement: .principal) {
//                Text("Smooth Typing")
//                    .font(.system(size: 26, weight: .bold))
//            }
//        }
//    }
//}
//#Preview {
//    TypingView()
//        .environmentObject(MotionManager())
//}
//
//  TypingView.swift
//  EaseSpace
//

//
//  TypingView.swift
//  EaseSpace
//

import SwiftUI

struct TypingView: View {

    @State private var typedText = ""
    @State private var showShareSheet = false
    @StateObject private var keyboardSettings = KeyboardSettings()
    @EnvironmentObject var motion: MotionManager

    var body: some View {

        StabilizedScreen {
            VStack(spacing: 0) {

                Text("\(typedText.count) characters • \(wordCount) words")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 6)

                ScrollView {
                    Text(typedText.isEmpty ? "Start typing with the smooth keyboard below..." : typedText)
                        .font(.system(size: 12))
                        .foregroundColor(typedText.isEmpty ? .secondary : .primary)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                        .padding()
                }
                .frame(maxHeight: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(UIColor.secondarySystemBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.blue.opacity(0.4), lineWidth: 2)
                )
                .padding()

                AdaptiveKeyboardView(text: $typedText, settings: keyboardSettings)
            }
            .padding(.top, -8)
        }
        .background(Color(UIColor.systemBackground).ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {

            // ✅ Title size 30 same line
            ToolbarItem(placement: .principal) {
                Text("Smooth Typing")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.primary)
            }

            // ✅ Three Dot Menu
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {

                    Button {
                        showShareSheet = true
                    } label: {
                        Label("Share Text", systemImage: "square.and.arrow.up")
                    }
                    .disabled(typedText.isEmpty)

                    Button(role: .destructive) {
                        typedText = ""
                    } label: {
                        Label("Clear Text", systemImage: "trash")
                    }

                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.title3)
                }
            }
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: [typedText])
        }
    }

    var wordCount: Int {
        typedText.split(separator: " ").count
    }
}
#Preview {
    TypingView()
        .environmentObject(MotionManager())
}
