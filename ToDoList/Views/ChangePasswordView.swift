//
//  ChangePasswordView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import SwiftUI

struct ChangePasswordView: View {
    @StateObject private var viewModel = ChangePasswordViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            // 🌿 พื้นหลังสีเขียว pastel
            Color(red: 0.95, green: 1.0, blue: 0.9)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 🔰 Header
                HeaderView(
                    title: "Change Password",
                    subtitle: "เปลี่ยนรหัสผ่านของคุณ",
                    angle: -10,
                    backgroundColor: .blue.opacity(0.7)
                )
                .ignoresSafeArea()
                
                Form {
                    // 🔐 รหัสผ่านใหม่
                    Section(header: Text("New Password").foregroundColor(.gray)) {
                        SecureField("Enter new password", text: $viewModel.newPassword)
                            .font(.system(size: 18))
                            .textContentType(.newPassword)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                            .foregroundColor(.primary)
                            .placeholder(when: viewModel.newPassword.isEmpty) {
                                Text("Enter new password").foregroundColor(.gray)
                            }
                            .listRowBackground(Color.white)
                    }
                    
                    // 🔐 ยืนยันรหัสผ่าน
                    Section(header: Text("Confirm Password").foregroundColor(.gray)) {
                        SecureField("Confirm new password", text: $viewModel.confirmPassword)
                            .font(.system(size: 18))
                            .textContentType(.newPassword)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                            .foregroundColor(.primary)
                            .placeholder(when: viewModel.confirmPassword.isEmpty) {
                                Text("Confirm new password").foregroundColor(.gray)
                            }
                            .listRowBackground(Color.white)
                    }
                    
                    // ปุ่มบันทึก
                    Section {
                        Button(action: {
                            viewModel.changePassword { success in
                                if success {
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                        dismiss()
                                    }
                                }
                            }
                        }) {
                            if viewModel.isSaving {
                                HStack {
                                    Spacer()
                                    ProgressView()
                                    Spacer()
                                }
                            } else {
                                Text("Change Password")
                                    .frame(maxWidth: .infinity)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 8)
                            }
                        }
                        .listRowBackground(Color.blue.opacity(0.7))
                    }
                    
                    // ❗️ Error / Success Message
                    if !viewModel.errorMessage.isEmpty {
                        Section {
                            Text(viewModel.errorMessage)
                                .foregroundColor(.red)
                                .font(.subheadline)
                                .multilineTextAlignment(.center)
                        }
                        .listRowBackground(Color.clear)
                    }
                    
                    if !viewModel.successMessage.isEmpty {
                        Section {
                            Text(viewModel.successMessage)
                                .foregroundColor(.green)
                                .font(.subheadline)
                                .multilineTextAlignment(.center)
                        }
                        .listRowBackground(Color.clear)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .scrollDismissesKeyboard(.interactively)
    }
}

extension View {
    @ViewBuilder
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            if shouldShow {
                placeholder()
            }
            self
        }
    }
}

#Preview {
    ChangePasswordView()
}
