//
//  TimePickerView.swift
//  skipperwatch Watch App
//
//  Created by Ramsey Khalaf on 21/12/2025.
//

import SwiftUI

struct TimePickerView: View {
    @Binding var selectedTime: Date
    
    private var todayRange: ClosedRange<Date> {
        let calendar = Calendar.current
        let now = Date()
        let startOfDay = calendar.startOfDay(for: now)
        guard let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) else {
            return now...now
        }
        
        return startOfDay...endOfDay
    }
    
    var body: some View {
        VStack {
            Text("Select Start Time")
                .font(.headline)
                .padding(.top)
            
            DatePicker(
                "Start Time",
                selection: $selectedTime,
                in: todayRange,
                displayedComponents: [.hourAndMinute]
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .frame(maxHeight: .infinity)
        }
        .padding()
    }
}

#Preview {
    TimePickerView(selectedTime: .constant(Date().addingTimeInterval(600)))
}

