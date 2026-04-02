//
//  StabilizedView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct StabilizedView<Content: View>: View {

    @EnvironmentObject var motion: MotionManager
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .offset(
                x: motion.offsetX * 0.15,
                y: motion.offsetY * 0.15
            )
            .animation(.easeOut(duration: 0.1), value: motion.offsetX)
    }
}
