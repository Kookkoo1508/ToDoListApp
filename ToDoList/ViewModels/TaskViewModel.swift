//
//  MainViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
import UserNotifications
import SwiftUI

class TaskViewModel: ObservableObject {
    @Published var tasks: [ToDoTask] = []
    private var db = Firestore.firestore()
    
    private var userId: String? {
        Auth.auth().currentUser?.uid
    }
    
    func addTask(from title: String, dueDate: Date?, shouldNotify: Bool = false, notifyBeforeMinutes: Int = 15) {
        guard let userId = userId else { return }
        
        let newTask = ToDoTask(
            title: title,
            isCompleted: false,
            createdAt: Date(),
            updatedAt: Date(),
            dueDate: dueDate,
            shouldNotify: shouldNotify,
            notifyBeforeMinutes: shouldNotify ? notifyBeforeMinutes : nil
        )
        
        do {
            let ref = try db.collection("users")
                .document(userId)
                .collection("tasks")
                .addDocument(from: newTask)
            
            var taskWithId = newTask
            taskWithId.id = ref.documentID
            scheduleNotification(for: taskWithId)
            
        } catch {
            print("Error adding task: \(error)")
        }
    }
    
    func loadTasks(for date: Date) {
        guard let userId = userId else { return }
        
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!
        
        db.collection("users")
            .document(userId)
            .collection("tasks")
            .whereField("dueDate", isGreaterThanOrEqualTo: startOfDay)
            .whereField("dueDate", isLessThan: endOfDay)
            .order(by: "dueDate", descending: false) // ✅ ใกล้สุดก่อน
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error filtering tasks: \(error)")
                    return
                }
                
                self.tasks = snapshot?.documents.compactMap {
                    do {
                        return try $0.data(as: ToDoTask.self)
                    } catch {
                        print("❌ Decode failed for document ID \(String(describing: $0.documentID)): \(error)")
                        return nil
                    }
                } ?? []
            }
    }

    func deleteTask(_ task: ToDoTask) {
        guard let userId = userId, let taskId = task.id else { return }
        
        db.collection("users")
            .document(userId)
            .collection("tasks")
            .document(taskId)
            .delete()
    }
    
    
    func scheduleReminder(for task: ToDoTask) {
        guard let dueDate = task.dueDate else { return }
        
        let content = UNMutableNotificationContent()
        content.title = "📌 อย่าลืม!"
        content.body = "ครบกำหนด: \(task.title)"
        content.sound = .default
        
        let triggerDate = Calendar.current.date(byAdding: .minute, value: -30, to: dueDate) ?? dueDate
        let trigger = UNCalendarNotificationTrigger(dateMatching: Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute], from: triggerDate), repeats: false)
        
        let request = UNNotificationRequest(
            identifier: task.id ?? UUID().uuidString,
            content: content,
            trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func countTasks(for date: Date, completion: @escaping (Int) -> Void) {
        guard let userId = userId else { return }
        
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: date)
        let end = calendar.date(byAdding: .day, value: 1, to: start)!
        
        db.collection("users")
            .document(userId)
            .collection("tasks")
            .whereField("createdAt", isGreaterThanOrEqualTo: start)
            .whereField("createdAt", isLessThan: end)
            .getDocuments { snapshot, error in
                if let error = error {
                    print("Error counting: \(error)")
                    completion(0)
                    return
                }
                completion(snapshot?.documents.count ?? 0)
            }
    }
    
    func sortTasks() {
        self.tasks = self.tasks.sorted {
            if $0.isCompleted == $1.isCompleted {
                // ถ้าเสร็จเหมือนกัน → ดู dueDate
                return ($0.dueDate ?? .distantFuture) < ($1.dueDate ?? .distantFuture)
            } else {
                // ไม่เหมือนกัน → false มาก่อน (ยังไม่เสร็จอยู่บน)
                return !$0.isCompleted && $1.isCompleted
            }
        }
    }
    
    func toggleTask(_ task: ToDoTask) {
        guard let userId = userId, let taskId = task.id else { return }
        
        let newCompleted = !task.isCompleted
        
        db.collection("users")
            .document(userId)
            .collection("tasks")
            .document(taskId)
            .updateData([
                "isCompleted": newCompleted,
                "updatedAt": Date()
            ]) { [weak self] error in
                guard let self = self else { return }
                
                if let index = self.tasks.firstIndex(where: { $0.id == task.id }) {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        self.tasks[index].isCompleted = newCompleted
                        self.tasks[index].updatedAt = Date()
                        self.sortTasks() // 🔄 ลำดับจะ animate
                    }
                }
            }
        
        if newCompleted {
            cancelNotification(for: taskId)
        }
    }

    struct IndexedTask: Identifiable {
        let id: String
        let task: ToDoTask
        let index: Int
        let total: Int
    }
    
    var indexedTasks: [IndexedTask] {
        let sorted = tasks.sorted {
            if $0.isCompleted == $1.isCompleted {
                return ($0.dueDate ?? .distantFuture) < ($1.dueDate ?? .distantFuture)
            } else {
                return !$0.isCompleted && $1.isCompleted
            }
        }
        
        return sorted.enumerated().compactMap { (index, task) in
            guard let id = task.id else { return nil }
            return IndexedTask(id: id, task: task, index: index, total: sorted.count)
        }
    }
    
    func scheduleNotification(for task: ToDoTask) {
        guard task.shouldNotify ?? false,  // 🔧 ป้องกัน nil
              let taskId = task.id,
              let due = task.dueDate else { return }
        
        let notifyMinutes = task.notifyBeforeMinutes ?? 15  // 🔧 ป้องกัน nil
        let triggerDate = Calendar.current.date(byAdding: .minute, value: -notifyMinutes, to: due) ?? due
        let timeInterval = max(triggerDate.timeIntervalSinceNow, 1)
        
        let content = UNMutableNotificationContent()
        content.title = "⏰ งานใกล้ถึงเวลาแล้ว"
        content.body = task.title
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: false)
        
        let request = UNNotificationRequest(identifier: taskId, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Schedule fail: \(error)")
            } else {
                print("✅ Notification set for \(task.title) (\(notifyMinutes) min before)")
            }
        }
    }

    func cancelNotification(for taskId: String) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [taskId])
    }
    
    @MainActor
    func refreshTasks() async {
        loadTasks(for: Date())
    }


}
