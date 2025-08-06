//
//  RegisterViewViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RegisterViewViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var message: String = ""
    @Published var isRegistered: Bool = false
    
    init(){
        
    }
    
    func register(completion: @escaping (Bool) -> Void) {
        guard validate() else {
            completion(false)
            return
        }
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else {
                completion(false)
                return
            }
            
            if let error = error {
                self.message = "สร้างบัญชีไม่สำเร็จ: \(error.localizedDescription)"
                completion(false)
            } else if let userId = result?.user.uid {
                self.insertUser(id: userId)
                self.isRegistered = true
                completion(true)
            } else {
                completion(false)
            }
        }
    }
    
    private func insertUser(id: String) {
        
        let newUser = User(id: id,
                           name: name,
                           email: email,
                           Joind: Date().timeIntervalSince1970)
        
        let db = Firestore.firestore()
        db.collection("users")
            .document(id)
            .setData(newUser.asDictionary) { error in
                if let error = error {
                    print(" Error saving user: \(error.localizedDescription)")
                    self.message = "เกิดข้อผิดพลาดในการบันทึกผู้ใช้"
                } else {
                    print("User saved successfully")
                    self.message = "สมัครสมาชิกเสร็จแล้ว"
                }
            }
    }
    
    func validate() -> Bool {
        message = ""
        
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty, !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            
            message = "กรุณากรอก Email และ Password ให้ครบ"
            return false
        }
        
        guard email.contains("@") else {
            message = "กรุณากรอก Email ให้ถูกต้อง"
            return false
        }
        
        guard password.count >= 6 else {
            message = "กรุณากรอก Password อย่างน้อย 6 ตัว"
            return false
        }
        return true
    }
}
