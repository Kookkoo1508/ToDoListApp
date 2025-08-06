//
//  TLButton.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 27/7/2568 BE.
//

import SwiftUI

struct TLButton: View {
    let title: String
    let backgroundColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .bold()
                .foregroundColor(.white)
                .frame(maxWidth: .infinity) // ✅ ขยายปุ่มให้เต็ม
                .padding() // ✅ เพิ่มพื้นที่สัมผัส
                .background(backgroundColor)
                .cornerRadius(10)
        }
    }
}

#Preview {
    TLButton(title: "Login", backgroundColor: .blue){
        print("Button tapped")
    }
}
