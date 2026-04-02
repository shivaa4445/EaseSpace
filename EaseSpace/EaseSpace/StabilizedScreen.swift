//
//  StabilizedScreen.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct StabilizedScreen<Content: View>: View {

    @EnvironmentObject var motion: MotionManager
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .offset(
                x: motion.offsetX * 0.38,
                y: motion.offsetY * 0.38
            )
            
    }
}

#Preview {
    StabilizedScreen {
        Text("EaseSpace Global Stabilization Preview")
            .padding()
    }
}
