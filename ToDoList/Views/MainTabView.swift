//
//  MainTabView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import SwiftUI

struct MainTabView: View {
    var onLogout: () -> Void
    @Binding var path: NavigationPath
    @StateObject private var taskViewModel = TaskViewModel()
    
    var body: some View {
            TabView {
                HomeView(viewModel: taskViewModel, path: $path)
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }
                
                ProfileTabView(onLogout: onLogout)
                    .tabItem {
                        Label("Profile", systemImage: "person.circle")
                    }
            }
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

#Preview {
//    MainTabView( onLogout: {})
}
