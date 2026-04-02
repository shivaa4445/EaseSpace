//
//  AdaptiveKeyboardView.swift
//  EaseSpace
//

import SwiftUI

struct AdaptiveKeyboardView: View {
    
    @Binding var text: String
    @ObservedObject var settings: KeyboardSettings
    @EnvironmentObject var motion: MotionManager
    
    @State private var isUppercase = true
    @State private var showNumbers = false
    @State private var predictions: [String] = []
    @State private var fingerLocation: CGPoint = .zero
    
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
        ["-","/",";",":","(",")","$","&","@","\""],
        [".",",","?","!","'"]
    ]
    
    var currentLayout: [[String]] {
        showNumbers ? numbers : (isUppercase ? uppercaseLetters : lowercaseLetters)
    }
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            if !text.isEmpty && !showNumbers {
                PredictionBar(predictions: generatePredictions()) { word in
                    replaceLastWord(with: word)
                }
            }
            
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
            .background(Color.clear)   // ✅ Removed gray background
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        fingerLocation = value.location
                    }
                    .onEnded { _ in
                        fingerLocation = .zero
                    }
            )
            
            accessibilityControls
        }
    }
    
    // MARK: - Components
    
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
                    .font(.system(size: 16, weight: .medium))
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
                    .frame(width: 60, height: settings.adaptiveKeyHeight)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.blue)
                    )
            }
        }
    }
    
    private var accessibilityControls: some View {
        VStack(spacing: 8) {
            
            HStack {
                Text("Sensitivity")
                Spacer()
                Text("\(Int(settings.tremorSensitivity))")
                    .foregroundColor(.blue)
            }
            
            Slider(value: $settings.tremorSensitivity, in: 10...50, step: 5)
                .tint(.blue)
            
            HStack {
                Text("Dynamic Key Spacing")
                Spacer()
                Toggle("", isOn: $settings.dynamicSpacing)
                    .labelsHidden()
            }
        }
        .padding()
        .background(Color.clear)   // ✅ Removed gray background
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
