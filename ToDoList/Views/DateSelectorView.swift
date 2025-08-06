//
//  DateSelectorView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 2/8/2568 BE.
//

import SwiftUI

struct DateSelectorView: View {
    @Binding var selectedDate: Date
    var onlyTime: Bool = false
    @State private var showPicker = false
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: onlyTime ? "clock" : "calendar")
                    .foregroundColor(.orange)
                Text(onlyTime ? "เลือกเวลา" : "เลือกวันและเวลา")
                    .font(.headline)
                    .foregroundColor(.black)
            }
            
            Button {
                withAnimation {
                    showPicker.toggle()
                }
            } label: {
                HStack {
                    Text(globalDateFormatter.string(from: selectedDate))
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(showPicker ? 180 : 0))
                        .animation(.easeInOut, value: showPicker)
                }
                .padding(10)
                .background(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3)))
            }
            
            if showPicker {
                DatePicker(
                    "",
                    selection: $selectedDate,
                    displayedComponents: onlyTime ? [.hourAndMinute] : [.date, .hourAndMinute]
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                .transition(.opacity.combined(with: .move(edge: .top)))
                .colorScheme(.light)
            }
        }
    }
    
    private var globalDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX") // ✅ ไม่แสดง BE
        formatter.calendar = Calendar(identifier: .gregorian) // ✅ ปฏิทินสากล
        formatter.dateFormat = "d MMM yyyy, HH:mm"
        return formatter
    }
}


struct DateSelectorView_Previews: PreviewProvider {
    struct Container: View {
        @State var date = Date()
        
        var body: some View {
            DateSelectorView(selectedDate: $date)
        }
    }
    
    static var previews: some View {
        Container()
    }
}

