//
//  ContentView.swift
//  Executive Timer
//
//  Created by Viktor Saranchuk on 14/12/2025.
//

import SwiftUI
internal import Combine

let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

struct ContentView: View {
    var body: some View {
        TabView {
            TimerView()
                .padding()
                .tabItem {
                    Label("Timer", systemImage: "timer")
                }
                .tag("Timer")
            TimerSettingsView()
                .padding()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag("Settings")
        }
    }
}

#Preview {
    ContentView()
}
