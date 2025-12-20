//
//  TimePickerView.swift
//  skipperwatch Watch App
//
//  Created by Ramsey Khalaf on 21/12/2025.
//

import SwiftUI

struct TimePickerView: View {
    @Binding var selectedTime: Date
    @State private var currentTime = Date()
    @State private var timer: Timer?
    
    private var todayRange: ClosedRange<Date> {
        let calendar = Calendar.current
        let now = Date()
        let startOfDay = calendar.startOfDay(for: now)
        guard let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) else {
            return now...now
        }
        
        return startOfDay...endOfDay
    }
    
    private var currentTimeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        return formatter.string(from: currentTime)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Current time anchored to top
            Text(currentTimeString)
                .font(.system(size: 48, weight: .regular, design: .monospaced))
                .monospacedDigit()
                .tracking(2)
                .foregroundColor(.primary)
                .minimumScaleFactor(0.3)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.top)
            
            // Remaining space with centered content
            VStack {
                Spacer()
                
                VStack {
                    Text("Select Start Time")
                        .font(.headline)
                    
                    DatePicker(
                        "Start Time",
                        selection: $selectedTime,
                        in: todayRange,
                        displayedComponents: [.hourAndMinute]
                    )
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                }
                
                Spacer()
            }
        }
        .padding()
        .onAppear {
            currentTime = Date()
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            currentTime = Date()
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    TimePickerView(selectedTime: .constant(Date().addingTimeInterval(600)))
}

