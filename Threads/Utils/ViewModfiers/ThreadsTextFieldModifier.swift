//
//  CustomTextField.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ThreadsTextFieldModifier: ViewModifier {
    func body(content : Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

