//
//  ContentView.swift
//  Executive Timer
//
//  Created by Viktor Saranchuk on 14/12/2025.
//

import SwiftUI

let defaultTime: CGFloat = 20

struct TimerView: View {
    @State private var timerRunning = false
    @State private var countdownTime: CGFloat = defaultTime
    
    var body: some View {
        
        let countdownColor: Color = {
            switch(countdownTime) {
                case 6... : return Color.green
                case 3...: return Color.yellow
                default: return Color.red
            }
        }()
        
        let strokeStyle = StrokeStyle(lineWidth: 15, lineCap: .round)
        
        let buttonIcon = timerRunning ? "pause.rectangle.fill" : "play.rectangle.fill"
        
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), style: strokeStyle)
            Circle()
                .trim(from: 0, to: 1 - ((defaultTime - countdownTime) / defaultTime))
                .stroke(countdownColor, style: strokeStyle)
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut)
            HStack(spacing: 25) {
                Label("", systemImage: buttonIcon)
                    .foregroundColor(.black).font(.title)
                    .onTapGesture {
                        timerRunning.toggle()
                    }
                Text("\(Int(countdownTime))")
                    .font(.largeTitle)
                Label("", systemImage: "gobackward")
                    .foregroundColor(.red)
                    .font(.title)
                    .onTapGesture {
                        timerRunning = false
                        countdownTime = defaultTime
                    }
            }
        }.padding().frame(width: 300, height: 300)
            .onReceive(timer, perform: { _ in
                guard timerRunning else { return }
                
                if countdownTime > 0 {
                    countdownTime -= 1
                } else {
                    timerRunning = false
                    countdownTime = defaultTime
                }
            })
        
    }
}

#Preview {
    TimerView()
}


