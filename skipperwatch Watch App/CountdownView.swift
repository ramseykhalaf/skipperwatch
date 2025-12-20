//
//  CountdownView.swift
//  skipperwatch Watch App
//
//  Created by Ramsey Khalaf on 21/12/2025.
//

import SwiftUI

struct CountdownView: View {
    let startTime: Date
    @State private var timeRemaining: TimeInterval = 0
    @State private var currentTime = Date()
    @State private var timer: Timer?
    
    private var currentTimeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        return formatter.string(from: currentTime)
    }
    
    private var countdownString: String {
        let absTime = abs(timeRemaining)
        let hours = Int(absTime) / 3600
        let minutes = Int(absTime) / 60 % 60
        let seconds = Int(absTime) % 60
        
        // After start time (timeRemaining <= 0), show count-up with "+" prefix
        if timeRemaining <= 0 {
            return String(format: "+%d:%02d:%02d", hours, minutes, seconds)
        } else {
            // Before start time, show countdown
            return String(format: "%d:%02d:%02d", hours, minutes, seconds)
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Current time anchored to top
            Text(currentTimeString)
                .font(.system(size: 48, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .foregroundColor(.primary)
                .minimumScaleFactor(0.3)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top)
            
            // Remaining space with centered countdown
            VStack {
                Spacer()
                
                Text(countdownString)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundColor(timeRemaining <= 0 ? .green : .primary)
                    .minimumScaleFactor(0.3)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                
                Spacer()
            }
        }
        .padding()
        .onAppear {
            currentTime = Date()
            updateTimeRemaining()
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private func updateTimeRemaining() {
        timeRemaining = startTime.timeIntervalSinceNow
        currentTime = Date()
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            updateTimeRemaining()
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    CountdownView(startTime: Date().addingTimeInterval(300))
}

