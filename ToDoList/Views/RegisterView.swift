//
//  RegisterView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = RegisterViewViewModel()
    @State private var showProfile = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // 🌿 พื้นหลังสีพาสเทล
                Color(red: 0.95, green: 1.0, blue: 0.9)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HeaderView(
                        title: "สมัครใช้งาน",
                        subtitle: "เริ่มต้นจัดระเบียบชีวิตของคุณ",
                        angle: -10,
                        backgroundColor: .yellow.opacity(0.6)
                    )
                    .ignoresSafeArea()
                    
                    ScrollView {
                        VStack(spacing: 24) {
                            // 🧾 Card Container
                            VStack(spacing: 20) {
                                TextField("ชื่อ - นามสกุล", text: $viewModel.name)
                                    .textFieldStyle(StyledInputField())
                                
                                TextField("อีเมล", text: $viewModel.email)
                                    .textFieldStyle(StyledInputField())
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .autocorrectionDisabled()
                                
                                SecureField("รหัสผ่าน", text: $viewModel.password)
                                    .textFieldStyle(StyledInputField())
                                    .autocapitalization(.none)
                                    .autocorrectionDisabled()
                                
                                TLButton(
                                    title: "สร้างบัญชี",
                                    backgroundColor: .yellow.opacity(0.6)
                                ) {
                                    viewModel.register { success in
                                        if success {
                                            showProfile = true
                                        }
                                    }
                                }
                                .padding(.top)
                                
                                if !viewModel.message.isEmpty {
                                    Text(viewModel.message)
                                        .foregroundColor(.red)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.95))
                            .cornerRadius(20)
                            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
                            .padding(.horizontal)
                            .padding(.top, 20)
                        }
                        .padding(.bottom, 40)
                    }
                    .scrollDismissesKeyboard(.interactively)
                    .navigationDestination(isPresented: $showProfile) {
                        ProfileView()
                    }
                }
            }
        }
    }
}

// ✅ Custom TextField Style สำหรับฟอร์มของเรา
struct StyledInputField: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(14)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .font(.system(size: 18))
    }
}

#Preview {
    RegisterView()
}
