//
//  MainViewModel.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
import PhotosUI
import FirebaseStorage


@MainActor
class ProfileViewViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading: Bool = true
    @Published var errorMessage: String = ""
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var isSaving = false
    @Published var message: String = ""
    @Published var isGoogleSignInUser: Bool = false
    @Published var imageData: Data?
    @Published var profileImageURL: URL?
    
    private let db = Firestore.firestore()
    
    init() {
        Task {
            await fetchUser()
        }
    }
    
    @MainActor
    func fetchUser() async {
        guard let currentUser = Auth.auth().currentUser else {
            errorMessage = "ไม่พบผู้ใช้"
            isLoading = false
            return
        }
        
        isGoogleSignInUser = currentUser.providerData.first?.providerID == "google.com"
        
        do {
            let snapshot = try await db.collection("users").document(currentUser.uid).getDocument()
            
            if let data = snapshot.data() {
                let jsonData = try JSONSerialization.data(withJSONObject: data)
                let user = try JSONDecoder().decode(User.self, from: jsonData)
                self.user = user
                
                // ผู้ใช้ทั่วไป: ดึงรูปจาก Firestore
                if !isGoogleSignInUser,
                   let urlString = data["profileImageURL"] as? String,
                   let url = URL(string: urlString) {
                    profileImageURL = url
                }
                
            } else {
                // ถ้าไม่มีข้อมูลใน Firestore: สร้าง user จาก Auth
                let newUser = User(
                    id: currentUser.uid,
                    name: currentUser.displayName ?? "ไม่ทราบชื่อ",
                    email: currentUser.email ?? "ไม่ทราบอีเมล",
                    Joind: currentUser.metadata.creationDate?.timeIntervalSince1970 ?? Date().timeIntervalSince1970,
                    profileImageURL: currentUser.photoURL?.absoluteString ?? ""
                )
                self.user = newUser
            }
            
            //  ผู้ใช้ Google: ใช้รูปจาก Auth
            if isGoogleSignInUser, let url = currentUser.photoURL {
                profileImageURL = url
            }
            
        } catch {
            errorMessage = "เกิดข้อผิดพลาดในการโหลดข้อมูล: \(error.localizedDescription)"
        }
        
        isLoading = false
    }

    
    func saveChanges(completion: @escaping (Bool) -> Void) {
        guard let userId = Auth.auth().currentUser?.uid else {
            completion(false)
            return
        }
        
        let db = Firestore.firestore()
        
        var updates: [String: Any] = [:]
        
        // อัปเดตเฉพาะ field ที่ถูกเปลี่ยนเท่านั้น
        if !name.isEmpty, name != user?.name {
            updates["name"] = name
        }
        
        if !email.isEmpty, email != user?.email {
            updates["email"] = email
        }
        
        guard !updates.isEmpty else {
            print("ไม่มีการเปลี่ยนแปลง")
            completion(true)
            return
        }
        
        db.collection("users").document(userId).updateData(updates) { error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error saving: \(error.localizedDescription)")
                    completion(false)
                } else {
                    // update local user model
                    if let newName = updates["name"] as? String {
                        self.user?.name = newName
                    }
                    if let newEmail = updates["email"] as? String {
                        self.user?.email = newEmail
                    }
                    completion(true)
                }
            }
        }
    }

    
    
    func uploadProfileImage(photoData: Data) async {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        Task.detached(priority: .userInitiated) {
            let storageRef = Storage.storage().reference().child("profileImages/\(uid).jpg")
            
            do {
                _ = try await storageRef.putDataAsync(photoData) // ✅ upload รูป
                let url = try await storageRef.downloadURL()     // ✅ ได้ download URL
                
                try await Firestore.firestore()
                    .collection("users")
                    .document(uid)
                    .updateData(["profileImageURL": url.absoluteString]) // ✅ save URL
                
                // ✅ กลับมา MainActor เพื่อ refresh UI
                Task { @MainActor in
                    await self.fetchUser()
                }


                
            } catch {
                print("Upload failed: \(error.localizedDescription)")
            }
        }
    }

}

