//
//  LoginViewViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import Foundation
import FirebaseAuth

class LoginViewViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var message: String = ""
    @Published var isLoggedIn: Bool = false
    
    init(){
        
    }
    
    func login(completion: @escaping (Bool) -> Void) {
        guard validate() else {
            print("❌ Validate failed: email=\(email), password=\(password)")
            completion(false)
            return
        }
        
        print("🚀 Trying to login with email=\(email), password.length=\(password.count)")
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else { return }
            
            if let error = error as NSError? {
                print("❌ Login failed: \(error.localizedDescription)")
                print("📋 Error code: \(error.code)")
                self.message = "ล็อกอินไม่สำเร็จ: \(error.localizedDescription)"
                completion(false)
            } else {
                print("✅ Login success")
                self.message = ""
                self.isLoggedIn = true
                completion(true)
            }
        }
    }

    
    func validate() -> Bool {
        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return false
        }
        
        // Optional: ตรวจ format email
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return predicate.evaluate(with: email)
    }

}
