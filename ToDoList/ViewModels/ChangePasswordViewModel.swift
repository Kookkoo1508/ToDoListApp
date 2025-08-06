//
//  ChangePasswordViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 5/8/2568 BE.
//

import Foundation
import FirebaseAuth

@MainActor
class ChangePasswordViewModel: ObservableObject {
    @Published var newPassword: String = ""
    @Published var confirmPassword: String = ""
    @Published var isSaving = false
    @Published var errorMessage = ""
    @Published var successMessage = ""
    
    func changePassword(completion: @escaping (Bool) -> Void) {
        guard !newPassword.isEmpty && !confirmPassword.isEmpty else {
            errorMessage = "กรุณากรอกรหัสผ่านให้ครบ"
            successMessage = ""
            completion(false)
            return
        }
        
        guard newPassword == confirmPassword else {
            errorMessage = "รหัสผ่านไม่ตรงกัน"
            successMessage = ""
            completion(false)
            return
        }
        
        isSaving = true
        errorMessage = ""
        successMessage = ""
        
        Auth.auth().currentUser?.updatePassword(to: newPassword) { error in
            DispatchQueue.main.async {
                self.isSaving = false
                if let error = error {
                    self.errorMessage = "เปลี่ยนรหัสผ่านไม่ได้: \(error.localizedDescription)"
                    completion(false)
                } else {
                    self.successMessage = "เปลี่ยนรหัสผ่านเรียบร้อยแล้ว"
                    completion(true)
                }
            }
        }
    }
}
