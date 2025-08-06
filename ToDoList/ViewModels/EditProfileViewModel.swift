//
//  EditProfileViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

@MainActor
class EditProfileViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var isSaving = false
    @Published var message: String = ""
    
    private let db = Firestore.firestore()
    
    func loadUserData() {
        guard let user = Auth.auth().currentUser else { return }
        db.collection("users").document(user.uid).getDocument { snapshot, error in
            if let data = snapshot?.data() {
                self.name = data["name"] as? String ?? ""
                self.email = data["email"] as? String ?? ""
            }
        }
    }
    
    func saveChanges(completion: @escaping (Bool) -> Void) {
        guard let user = Auth.auth().currentUser else {
            completion(false)
            return
        }
        isSaving = true
        db.collection("users").document(user.uid).updateData([
            "name": name,
            "email": email
        ]) { error in
            DispatchQueue.main.async {
                self.isSaving = false
                if let error = error {
                    self.message = "❌ บันทึกไม่สำเร็จ: \(error.localizedDescription)"
                    completion(false)
                } else {
                    self.message = "✅ บันทึกเรียบร้อย"
                    completion(true)
                }
            }
        }
    }
}
