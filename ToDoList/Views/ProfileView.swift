//
//  ProfileView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HeaderView(
                    title: "Profile",
                    subtitle: "Personal Profile",
                    angle: 170,
                    backgroundColor: .yellow
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        if viewModel.isLoading {
                            ProgressView("กำลังโหลดข้อมูล...")
                        } else if let user = viewModel.user {
                            Text("👤 \(user.name)")
                                .font(.title)
                                .bold()
                            
                            Text("📧 \(user.email)")
                                .font(.subheadline)
                            
                            Text("📅 เข้าร่วมเมื่อ \(formatDate(user.Joind))")
                                .font(.footnote)
                                .foregroundColor(.gray)
                        } else {
                            Text("❌ \(viewModel.errorMessage)")
                                .foregroundColor(.red)
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
        }
    }
    
    private func formatDate(_ timestamp: TimeInterval) -> String {
        let date = Date(timeIntervalSince1970: timestamp)
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }
}


#Preview {
    ProfileView()
}
