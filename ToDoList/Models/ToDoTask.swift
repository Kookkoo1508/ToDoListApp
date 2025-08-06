//
//  Task.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import Foundation
import FirebaseFirestore

struct ToDoTask: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var isCompleted: Bool
    var createdAt: Date
    var updatedAt: Date?
    var dueDate: Date?
    
    // 🔧 เปลี่ยนจาก default value → เป็น optional
    var shouldNotify: Bool? = false
    var notifyBeforeMinutes: Int? = 15
    
    init(
        id: String? = nil,
        title: String,
        isCompleted: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        dueDate: Date? = Date(),
        shouldNotify: Bool? = false,
        notifyBeforeMinutes: Int? = 15
    ) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.dueDate = dueDate
        self.shouldNotify = shouldNotify
        self.notifyBeforeMinutes = notifyBeforeMinutes
    }
}
