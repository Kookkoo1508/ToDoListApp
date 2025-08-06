//
//  LoginView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI
import GoogleSignIn
import GoogleSignInSwift
import FirebaseAuth
import FirebaseCore

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewViewModel()
    @State private var showProfile = false
    var onLoginSuccess: (() -> Void)? = nil
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.87, green: 0.95, blue: 0.87) // พื้นหลังพาสเทล
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HeaderView(
                        title: "To Do List",
                        subtitle: "Get Things Done",
                        angle: 170,
                        backgroundColor: .green
                    )
                    .ignoresSafeArea()
                    
                    ScrollView {
                        VStack(spacing: 20) {
                            Group {
                                TextField("Email Address", text: $viewModel.email)
                                    .autocapitalization(.none)
                                    .keyboardType(.emailAddress)
                                    .textContentType(.emailAddress)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .shadow(color: .gray.opacity(0.1), radius: 4, x: 0, y: 2)
                                
                                SecureField("Password", text: $viewModel.password)
                                    .textContentType(.password)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .shadow(color: .gray.opacity(0.1), radius: 4, x: 0, y: 2)
                            }
                            
                            TLButton(title: "Login", backgroundColor: .blue) {
                                viewModel.login { success in
                                    if success {
                                        showProfile = true
                                        onLoginSuccess?()
                                    }
                                }
                            }
                            .padding(.horizontal, 15)
                            
                            GoogleSignInButton(action: handleGoogleSignIn)
                                .frame(height: 50)
                                .padding(.horizontal)
                            
                            if !viewModel.message.isEmpty {
                                Text(viewModel.message)
                                    .foregroundColor(.red)
                                    .multilineTextAlignment(.center)
                            }
                            
                            VStack(spacing: 4) {
                                Text("New around here?")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                NavigationLink("Create an account", destination: RegisterView())
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                            .padding(.top, 30)
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 40)
                        .padding(.bottom)
                    }
                    .scrollDismissesKeyboard(.interactively)
                    .navigationDestination(isPresented: $viewModel.isLoggedIn) {
                        ProfileView()
                    }
                }
            }
        }
    }
    
    func handleGoogleSignIn() {
        
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootVC = windowScene.windows.first?.rootViewController else {
            print("ไม่พบ rootViewController")
            return
        }
        
        GIDSignIn.sharedInstance.signIn(withPresenting: rootVC) { result, error in
            if let error = error {
                print("Google Sign-In error: \(error.localizedDescription)")
                return
            }
            
            guard let user = result?.user,
                  let idToken = user.idToken?.tokenString else {
                print("ไม่พบ idToken")
                return
            }
            let accessToken = user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            
            Auth.auth().signIn(with: credential) { result, error in
                if let error = error {
                    print("Firebase Sign-In ผิดพลาด: \(error.localizedDescription)")
                } else {
                    print("✅ เข้าระบบสำเร็จ: \(result?.user.email ?? "-")")
                    showProfile = true
                    onLoginSuccess?()
                }
            }
        }
    }
}

#Preview {
    LoginView()
}




