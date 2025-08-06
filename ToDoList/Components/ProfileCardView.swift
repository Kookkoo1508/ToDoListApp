//
//  ProfileCardView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 30/7/2568 BE.
//

import SwiftUI

struct ProfileCardView: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
            
            Text(content)
                .font(.subheadline)
                .foregroundColor(.black)
        }
        .frame(maxWidth: 300)
        .padding()
        .background(Color(red: 1.0, green: 0.8, blue: 0.9).opacity(0.4))
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
        
    }
}

#Preview {
    ProfileCardView(title: "Profile", content: "IOS App")
}
