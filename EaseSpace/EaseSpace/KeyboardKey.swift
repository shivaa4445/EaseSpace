import SwiftUI

struct KeyboardKey: View {
    
    let letter: String
    let isWide: Bool
    let settings: KeyboardSettings
    let fingerLocation: CGPoint
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        
        GeometryReader { geo in
            
            let frame = geo.frame(in: .global)
            
            let distance = hypot(
                fingerLocation.x - frame.midX,
                fingerLocation.y - frame.midY
            )
            
            let focusRadius: CGFloat = 70
            let shrinkRadius: CGFloat = 140
            
            let scale: CGFloat =
                distance < focusRadius ? 1.18 :
                (distance < shrinkRadius ? 0.92 : 1.0)
            
            ZStack {
                
                // 🍎 Magnification Bubble
                if isPressed {
                    Text(letter)
                        .font(.system(size: 34, weight: .medium))
                        .foregroundColor(.primary)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(UIColor.systemBackground))
                                .shadow(color: Color.black.opacity(0.25),
                                        radius: 12, x: 0, y: 6)
                        )
                        .offset(y: -85)
                        .transition(.scale.combined(with: .opacity))
                        .zIndex(1)
                }
                
                // 🔤 Base Key
                Text(letter)
                    .font(.system(size: 22))
                    .foregroundColor(.primary)
                    .frame(
                        width: isWide ? 150 : nil,
                        height: settings.adaptiveKeyHeight
                    )
                    .frame(maxWidth: isWide ? 150 : .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(UIColor.secondarySystemBackground))
                            .shadow(color: Color.black.opacity(0.08),
                                    radius: 2, x: 0, y: 1)
                    )
                    .scaleEffect(isPressed ? 1.08 : scale)
            }
            .animation(.easeOut(duration: 0.15), value: scale)
            .animation(.spring(response: 0.25,
                               dampingFraction: 0.75),
                       value: isPressed)
            .contentShape(Rectangle())
            .onTapGesture {
                
                guard settings.shouldRegisterTap() else { return }
                
                settings.triggerHaptic()
                
                isPressed = true
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.13) {
                    isPressed = false
                }
                
                action()
            }
        }
        .frame(height: settings.adaptiveKeyHeight)
    }
}
