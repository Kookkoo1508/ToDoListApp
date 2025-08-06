//
//  SidebarItem.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

enum SidebarItem: String, CaseIterable, Identifiable {
    case profile = "Profile"
    case settings = "Setting"
    case logout = "Logout"
    
    var id: String { self.rawValue }
}
