//
//  SidebarView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//

import SwiftUI

struct SidebarView: View {
    @Binding var isLoggedIn: Bool
    @State private var selection: SidebarItem? = .profile
    
    var body: some View {
        NavigationStack {
            VStack {
                // Header
                HStack {
                    Spacer()
                    Text("Menu")
                        .font(.title3)
                        .bold()
                    Menu {
                        ForEach(SidebarItem.allCases) { item in
                            Button(item.rawValue) {
                                selection = item
                            }
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title2)
                    }
                }
                .padding()
                
                Divider()
                
                Group {
                    switch selection {
                        case .profile:
                            ProfileView()
                        case .settings:
                            SettingsView()
                        case .logout:
                            LogoutView(isLoggedIn: $isLoggedIn)
                        case .none:
                            Text("เลือกรายการจากเมนู")
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            }
        }
    }
}


#Preview {
    SidebarView(isLoggedIn: .constant(true))
}
