//
//  ProfileView2.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 30/7/2568 BE.
//

import SwiftUI

struct ProfileView2: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                // MARK: - Profile Header
                VStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.blue)
                    
                    Text("Thana Thiti")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("thana@email.com")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 40)
                
                // MARK: - Card: Profile Info
                ProfileCardView(
                    title: "About Me",
                    content: "iOS Developer • AI Enthusiast • Laravel & Swift Lover 💙"
                )
                
                // MARK: - Card: Settings
                VStack(spacing: 16) {
                    SettingsRow(icon: "gearshape.fill", title: "Account Settings")
                    SettingsRow(icon: "bell.fill", title: "Notifications")
                    SettingsRow(icon: "shield.fill", title: "Privacy & Security")
                    SettingsRow(icon: "questionmark.circle.fill", title: "Help Center")
                    SettingsRow(icon: "arrow.right.square.fill", title: "Sign Out", isDestructive: true)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("My Profile")
    }
}

#Preview {
    ProfileView2()
}
