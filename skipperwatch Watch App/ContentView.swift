//
//  ContentView.swift
//  skipperwatch Watch App
//
//  Created by Ramsey Khalaf on 21/12/2025.
//

import SwiftUI

enum AppMode {
    case timeSelection
    case countdown
}

struct ContentView: View {
    @State private var currentMode: AppMode = .timeSelection
    @AppStorage("selectedStartTime") private var selectedStartTime: Double = 0
    
    var body: some View {
        Group {
            switch currentMode {
            case .timeSelection:
                TimePickerView(selectedTime: Binding(
                    get: { 
                        if selectedStartTime > 0 {
                            let savedDate = Date(timeIntervalSince1970: selectedStartTime)
                            // If saved date is today, use it; otherwise use default
                            if Calendar.current.isDate(savedDate, inSameDayAs: Date()) {
                                return savedDate
                            }
                        }
                        return Date().addingTimeInterval(600) // 10 minutes in the future
                    },
                    set: { selectedStartTime = $0.timeIntervalSince1970 }
                ))
            case .countdown:
                CountdownView(startTime: selectedStartTime > 0 ? Date(timeIntervalSince1970: selectedStartTime) : Date().addingTimeInterval(600))
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            toggleMode()
        }
    }
    
    private func toggleMode() {
        withAnimation {
            currentMode = currentMode == .timeSelection ? .countdown : .timeSelection
        }
    }
}

#Preview {
    ContentView()
}
