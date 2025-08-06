//
//  GrayPlaceholderTextField.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 5/8/2568 BE.
//

import SwiftUI

struct GrayPlaceholderTextField: View {
    var placeholder: String
    @Binding var text: String
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(.gray)
                    .padding(.leading, 5)
            }
            TextField("", text: $text)
                .padding(5)
        }
    }
}

#Preview {
    GrayPlaceholderTextField( placeholder: "Test", text: .constant("Test"))
}
