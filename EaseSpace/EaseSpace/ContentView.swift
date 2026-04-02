//
//  ContentView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var motion = MotionManager()

    var body: some View {

        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)

            Text("Hello, world!")
        }
        .padding()

       
        .offset(x: motion.offsetX, y: motion.offsetY)
        .animation(.easeOut(duration: 0.15), value: motion.offsetX)
    }
}


#Preview {
    ContentView()
}
