//
//  EditProfileView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import SwiftUI

struct EditProfileView: View {
    @ObservedObject var viewModel: ProfileViewViewModel
    @Environment(\.dismiss) var dismiss
    @State private var newName: String = ""
    
    var body: some View {
        ZStack {
            // 🌿 พื้นหลังสีพาสเทล
            Color(red: 0.95, green: 1.0, blue: 0.9)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 🌟 Header
                HeaderView(
                    title: "Edit Profile",
                    subtitle: "แก้ไขข้อมูลส่วนตัว",
                    angle: -10,
                    backgroundColor: .orange.opacity(0.6)
                )
                .ignoresSafeArea()
                
                // ✍️ ฟอร์มแก้ไขชื่อ
                Form {
                    Section(header: Text("Name").foregroundColor(.gray)) {
//                        TextField("Enter your name", text: $newName)
//                            .autocapitalization(.words)
//                            .disableAutocorrection(true)
//                            .font(.system(size: 18))
//                            .listRowBackground(Color.white)
                        GrayPlaceholderTextField(placeholder: "Enter your name", text: $newName)
                            .font(.system(size: 18))
                            .background(Color.white)
                            .listRowBackground(Color.white)
                    }
                    
                    Section {
                        Button(action: {
                            viewModel.name = newName
                            viewModel.isSaving = true
                            viewModel.saveChanges { success in
                                viewModel.isSaving = false
                                if success {
                                    dismiss()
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
                                Text("Save")
                                    .frame(maxWidth: .infinity)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 8)
                            }
                        }
                        .listRowBackground(Color.orange.opacity(0.6))
                    }
                }
                .scrollContentBackground(.hidden)
                .onAppear {
                    newName = viewModel.user?.name ?? ""
                }
            }
        }
    }
}


#Preview {
    EditProfileView(viewModel: ProfileViewViewModel())
}

