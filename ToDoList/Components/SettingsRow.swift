//
//  SettingsRow.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 30/7/2568 BE.
//

import SwiftUI

struct SettingsRow: View {
    let icon: String
    let title: String
    var isDestructive: Bool = false
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(isDestructive ? .red : .blue)
                .frame(width: 24)
            
            Text(title)
                .foregroundColor(isDestructive ? .red : .primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    SettingsRow(icon: "link.badge.plus", title: "Test", isDestructive: false)
}
