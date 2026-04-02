//
//  AdaptiveKeyboardView.swift
//  EaseSpace
//

import SwiftUI

struct AdaptiveKeyboardView: View {
    
    @Binding var text: String
    @ObservedObject var settings: KeyboardSettings
    
    @State private var isUppercase = true
    @State private var showNumbers = false
    @State private var predictions: [String] = []
    @State private var fingerLocation: CGPoint = .zero
    @State private var showAccessibilityPanel = false
    
    let uppercaseLetters = [
        ["Q","W","E","R","T","Y","U","I","O","P"],
        ["A","S","D","F","G","H","J","K","L"],
        ["Z","X","C","V","B","N","M"]
    ]
    
    let lowercaseLetters = [
        ["q","w","e","r","t","y","u","i","o","p"],
        ["a","s","d","f","g","h","j","k","l"],
        ["z","x","c","v","b","n","m"]
    ]
    
    let numbers = [
        ["1","2","3","4","5","6","7","8","9","0"],
        ["-","/",";",":",  "(",")",  "$","&","@","\""],
        [".",",","?","!","'"]
    ]
    
    var currentLayout: [[String]] {
        showNumbers ? numbers : (isUppercase ? uppercaseLetters : lowercaseLetters)
    }
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // Prediction bar
            if !text.isEmpty && !showNumbers {
                PredictionBar(predictions: generatePredictions()) { word in
                    replaceLastWord(with: word)
                }
            }
            
            // Key rows
            VStack(spacing: settings.keySpacing) {
                
                ForEach(Array(currentLayout.enumerated()), id: \.offset) { index, row in
                    
                    HStack(spacing: settings.keySpacing) {
                        
                        if index == 2 && !showNumbers {
                            shiftKey
                        }
                        
                        ForEach(row, id: \.self) { letter in
                            KeyboardKey(
                                letter: letter,
                                isWide: false,
                                settings: settings,
                                fingerLocation: fingerLocation
                            ) {
                                text.append(letter)
                                updatePredictions()
                            }
                        }
                        
                        if index == 2 {
                            deleteKey
                        }
                    }
                }
                
                bottomRow
            }
            .padding(.horizontal, 3)
            .padding(.vertical, 8)
            .background(Color.clear)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in fingerLocation = value.location }
                    .onEnded { _ in fingerLocation = .zero }
            )
            
            // Accessibility toggle button
            Divider()
                .padding(.horizontal, 16)
            
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                    showAccessibilityPanel.toggle()
                }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 13, weight: .medium))
                    Text("Accessibility")
                        .font(.system(size: 13, weight: .medium))
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 11, weight: .medium))
                        .rotationEffect(.degrees(showAccessibilityPanel ? 180 : 0))
                }
                .foregroundColor(.secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            
            if showAccessibilityPanel {
                accessibilityControls
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }
    
    // MARK: - Sub-views
    
    private var shiftKey: some View {
        Button {
            isUppercase.toggle()
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        } label: {
            Image(systemName: isUppercase ? "shift.fill" : "shift")
                .font(.system(size: 18))
                .frame(width: 42, height: settings.adaptiveKeyHeight)
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color(UIColor.systemGray4))
                )
        }
    }
    
    private var deleteKey: some View {
        Button {
            if !text.isEmpty {
                text.removeLast()
                updatePredictions()
            }
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        } label: {
            Image(systemName: "delete.left")
                .font(.system(size: 18))
                .frame(width: 42, height: settings.adaptiveKeyHeight)
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color(UIColor.systemGray4))
                )
        }
    }
    
    private var bottomRow: some View {
        HStack(spacing: settings.keySpacing) {
            
            Button {
                showNumbers.toggle()
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            } label: {
                Text(showNumbers ? "ABC" : "123")
                    .font(.system(size: 15, weight: .medium))
                    .frame(width: 60, height: settings.adaptiveKeyHeight)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(UIColor.systemGray4))
                    )
            }
            
            KeyboardKey(
                letter: "space",
                isWide: true,
                settings: settings,
                fingerLocation: fingerLocation
            ) {
                text.append(" ")
                updatePredictions()
            }
            
            Button {
                UIPasteboard.general.string = text
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            } label: {
                Image(systemName: "doc.on.doc")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.primary)
                    .frame(width: 44, height: settings.adaptiveKeyHeight)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(UIColor.secondarySystemBackground))
                    )
            }
            .disabled(text.isEmpty)
            .opacity(text.isEmpty ? 0.4 : 1)
            
            Button {
                text.append("\n")
                settings.triggerHaptic()
            } label: {
                Image(systemName: "return")
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .medium))
                    .frame(width: 60, height: settings.adaptiveKeyHeight)
                    .background(
                        LinearGradient(
                            colors: [Color.accentColor, Color.purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    )
            }
        }
    }
    
    private var accessibilityControls: some View {
        VStack(spacing: 12) {
            
            HStack {
                Label("Sensitivity", systemImage: "hand.raised.fingers.spread")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                Spacer()
                Text("\(Int(settings.tremorSensitivity))")
                    .font(.system(size: 14, weight: .semibold, design: .monospaced))
                    .foregroundColor(.accentColor)
            }
            
            Slider(value: $settings.tremorSensitivity, in: 10...50, step: 5)
                .tint(.accentColor)
            
            HStack {
                Label("Dynamic Key Spacing", systemImage: "arrow.left.and.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                Spacer()
                Toggle("", isOn: $settings.dynamicSpacing)
                    .labelsHidden()
                    .tint(.accentColor)
            }
        }
        .padding(16)
        .background(Color(UIColor.secondarySystemBackground).opacity(0.6))
    }
    
    // MARK: - Prediction Logic
    
    private func generatePredictions() -> [String] {
        let lastWord = text.split(separator: " ").last?.lowercased() ?? ""
        let commonWords = ["hello","health","help","here","have","how","house"]
        
        return commonWords
            .filter { $0.hasPrefix(lastWord) && $0 != lastWord }
            .prefix(3)
            .map { String($0) }
    }
    
    private func replaceLastWord(with word: String) {
        if let lastSpace = text.lastIndex(of: " ") {
            text = String(text[...lastSpace]) + word + " "
        } else {
            text = word + " "
        }
    }
    
    private func updatePredictions() {
        predictions = generatePredictions()
    }
}
