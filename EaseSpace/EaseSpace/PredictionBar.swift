//
//  PredictionBar.swift
//  EaseSpace
//

import SwiftUI

struct PredictionBar: View {
    
    let predictions: [String]
    let onSelect: (String) -> Void
    
    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(predictions, id: \.self) { word in
                    Button {
                        onSelect(word)
                    } label: {
                        Text(word)
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color.white.opacity(0.95))
                                    .shadow(color: .black.opacity(0.08), radius: 1, x: 0, y: 1)
                            )
                    }
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
        }
        .frame(height: 44)
        .background(Color(UIColor.systemGray5))
    }
}
