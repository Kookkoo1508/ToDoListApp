//
//  HeaderView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import SwiftUI

struct HeaderView: View {
    let title: String
    let subtitle: String
    let angle: Double
    let backgroundColor: Color
    
    @State private var animateTitle = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [backgroundColor.opacity(0.8), backgroundColor]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .rotationEffect(.degrees(angle))
            .ignoresSafeArea(edges: .top)
            .overlay(
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 300, height: 300)
                    .blur(radius: 30)
                    .offset(x: 100, y: -80)
            )
            .overlay(
                Circle()
                    .fill(Color.white.opacity(0.05))
                    .frame(width: 200, height: 200)
                    .blur(radius: 30)
                    .offset(x: -120, y: -60)
            )
            
            VStack(spacing: 12) {
                Spacer().frame(height: 60)
                
                // ✨ Animated Title
                Text(title)
                    .font(.system(size: 42, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .white.opacity(0.4), radius: 8, x: 0, y: 2)
                    .scaleEffect(animateTitle ? 1.05 : 0.9)
                    .opacity(animateTitle ? 1 : 0)
                    .animation(.easeOut(duration: 1.0), value: animateTitle)
                
                Text(subtitle)
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.95))
                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
            }
            .multilineTextAlignment(.center)
            .padding(.horizontal)
            .onAppear {
                animateTitle = true
            }
        }
        .frame(maxWidth: .infinity, minHeight: 220, maxHeight: 260)
        .clipped()
    }
}

#Preview {
    HeaderView(
        title: "To Do List",
        subtitle: "Get Things Done",
        angle: 160,
        backgroundColor: .green
    )
}

