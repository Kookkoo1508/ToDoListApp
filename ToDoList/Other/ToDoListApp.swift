//
//  ToDoListApp.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI
import FirebaseCore
import GoogleSignIn
import FirebaseAppCheck


func requestNotificationPermission() {
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
        if granted {
            print("Notification permission granted")
        } else if let error = error {
            print("Notification permission error: \(error.localizedDescription)")
        } else {
            print("Notification permission denied by user")
        }
    }
}

@main
struct ToDoListApp: App {
    init() {
        
        let providerFactory = MyAppCheckProviderFactory()
        AppCheck.setAppCheckProviderFactory(providerFactory)
        
        FirebaseApp.configure()
        requestNotificationPermission()
        UNUserNotificationCenter.current().delegate = NotificationDelegate.shared
        
        if let clientID = FirebaseApp.app()?.options.clientID {
            GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)
        } else {
            print("ไม่พบ clientID จาก FirebaseApp")
        }
        
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UITraitCollection.current.userInterfaceStyle == .dark ? UIColor.black : UIColor.white
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
    }
    
    var body: some Scene {
        WindowGroup {
            MainView()
        }
    }
}
