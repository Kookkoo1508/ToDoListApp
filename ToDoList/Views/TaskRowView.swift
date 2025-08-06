//
//  TaskRowView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 2/8/2568 BE.
//

import SwiftUI

struct TaskRowView: View {
    let task: ToDoTask
    let index: Int
    let total: Int
    
    var isOverdue: Bool {
        guard let due = task.dueDate else { return false }
        return due < Date() && !task.isCompleted
    }
    
    let onToggle: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundColor(task.isCompleted ? .green : .gray)
                .onTapGesture {
                    onToggle()
                }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .strikethrough(task.isCompleted, color: .gray)
                    .foregroundColor(task.isCompleted ? .gray : .black)
                    .font(.body)
                
                if isOverdue {
                    Text("⏰ เลยกำหนดแล้ว!")
                        .font(.caption2)
                        .foregroundColor(.gray)
                        .bold()
                } else if let due = task.dueDate {
                    Text("⏰ \(due.formatted(date: .abbreviated, time: .shortened))")
                        .font(.caption2)
                        .foregroundColor(textColorForDueDate(task.dueDate))
                }
            }
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(colorForDueDate(task.dueDate))
                .shadow(color: .gray.opacity(0.1), radius: 2, x: 0, y: 1)
        )
        .padding(.vertical, 6)
        .padding(.horizontal)
        .swipeActions {
            Button(role: .destructive, action: onDelete) {
                Label("ลบ", systemImage: "trash")
            }
        }
    }
    
    func colorForDueDate(_ dueDate: Date?) -> Color {
        guard let dueDate = dueDate else {
            return Color.gray.opacity(0.2)
        }
        
        let timeLeft = dueDate.timeIntervalSinceNow
        
        if timeLeft < 0 {
            // เกินเวลา: เทาจาง
            return Color(red: 0.7, green: 0.7, blue: 0.7).opacity(0.3)
        } else if timeLeft <= 3600 {
            // ≤ 1 ชม.: ส้มน้ำตาลนิดๆ
            return Color(red: 1.0, green: 0.85, blue: 0.7).opacity(0.35)
        } else if timeLeft <= 3 * 3600 {
            // ≤ 3 ชม.: ชมพูพาสเทล
            return Color(red: 1.0, green: 0.8, blue: 0.9).opacity(0.4)
        } else if timeLeft <= 6 * 3600 {
            // ≤ 6 ชม.: เหลืองนวล
            return Color(red: 1.0, green: 0.95, blue: 0.6).opacity(0.4)
        } else if timeLeft <= 9 * 3600 {
            // ≤ 9 ชม.: เขียวพาสเทล
            return Color(red: 0.7, green: 0.9, blue: 0.7).opacity(0.4)
        } else {
            // > 12 ชม.: เขียวนวล
            return Color(red: 0.8, green: 1.0, blue: 0.8).opacity(0.4)
        }
    }
    
    func textColorForDueDate(_ dueDate: Date?) -> Color {
        guard let dueDate = dueDate else { return .primary }
        
        let timeLeft = dueDate.timeIntervalSinceNow
        
        if timeLeft < 0 {
            return .white
        } else if timeLeft <= 3600 {
            return .black.opacity(0.9)
        } else {
            return .black
        }
    }

}


struct TaskRowView_Previews: PreviewProvider {
    static var previews: some View {
        TaskRowView(
            task: ToDoTask(
                id: "preview-id",
                title: "ไปตลาดซื้อของ",
                isCompleted: false,
                createdAt: Date(),
                updatedAt: Date(),
                dueDate: Date().addingTimeInterval(3600),
            ),
            index: 1,
            total: 1,
            onToggle: {
                print("✅ Toggle Preview")
            },
            onDelete: {
                print("🗑 Delete Preview")
            }
        )
    }
}
