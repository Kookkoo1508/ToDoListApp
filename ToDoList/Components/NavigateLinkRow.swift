//
//  NavigateLinkRow.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 30/7/2568 BE.
//

import SwiftUI

struct NavigateLinkRow<Destination: View>: View {
    let icon: String
    let title: String
    var destination: Destination
    
    var body: some View {
        NavigationLink(destination: destination) {
            Label(title, systemImage: icon)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigateLinkRow(icon: "link.badge.plus", title: "Test", destination: ProfileView())
}
