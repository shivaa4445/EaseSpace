
//  MainTabView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct MainTabView: View {

    var body: some View {

        TabView {

            NavigationStack {
                HomeReadingView()
            }
            .tabItem {
                Label("Reading", systemImage: "book.fill")
            }

            NavigationStack {
                StabilizedScreen {
                    TypingView()
                }
            }
            .tabItem {
                Label("Type", systemImage: "keyboard.fill")
            }
        }
        .tint(Color.blue)
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}

#Preview {
    MainTabView()
        .environmentObject(MotionManager())
}
