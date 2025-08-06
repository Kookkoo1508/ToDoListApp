//
//  LogoutView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import SwiftUI
import FirebaseAuth

struct LogoutView: View {
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            Text("คุณต้องการออกจากระบบหรือไม่?")
            Button("ยืนยันออกจากระบบ", role: .destructive) {
                do {
                    try Auth.auth().signOut()
                    isLoggedIn = false
                } catch {
                    print("Logout failed: \(error.localizedDescription)")
                }
            }
        }
        .padding()
    }
}

#Preview {
    LogoutView(isLoggedIn: .constant(true))
}
