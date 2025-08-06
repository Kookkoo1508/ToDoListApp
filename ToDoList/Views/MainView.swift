//
//  ContentView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI
import FirebaseAuth

struct MainView: View {
    @State private var isLoggedIn: Bool = false
    @State private var path: NavigationPath = NavigationPath()
    @StateObject private var taskViewModel = TaskViewModel()
    
    var body: some View {

        ZStack {
            if isLoggedIn {
                MainTabView(onLogout: {
                    isLoggedIn = false
                }, path: $path)
            } else {
                LoginView(onLoginSuccess: {
                    isLoggedIn = true
                })
            }
        }
        .onAppear {
            if Auth.auth().currentUser != nil {
                isLoggedIn = true
            }
        }
    }
}


#Preview {
    MainView()
}
