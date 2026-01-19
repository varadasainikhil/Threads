//
//  SignUpView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct SignUpView: View {
    
    @StateObject var viewModel = SignUpViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack{
            Spacer()
            Image("threads-app-icon")
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .padding()
            
            VStack{
                TextField("Enter your Full Name", text: $viewModel.name)
                    .modifier(ThreadsTextFieldModifier())
                
                TextField("Enter your Username", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
                    .modifier(ThreadsTextFieldModifier())
                
                TextField("Enter your Email", text: $viewModel.email)
                    .textInputAutocapitalization(.never)
                    .modifier(ThreadsTextFieldModifier())
                
                SecureField("Enter your Password", text: $viewModel.password)
                    .modifier(ThreadsTextFieldModifier())
                
                Button {
                    //
                    Task{
                        try await viewModel.signUp()
                    }
                } label: {
                    Text("Sign Up")
                        .modifier(ThreadsButtonModifier())
                }
                
                .padding(.top)
                
            }
            .padding(.horizontal)
            
            Spacer()
            
            Divider()
            
            Button {
                dismiss()
            } label: {
                HStack(spacing: 3){
                    Text("Already have an account? ")
                    Text("Sign in")
                        .fontWeight(.semibold)
                }
                .font(.footnote)
                .foregroundStyle(.black)
            }
            .padding(.top)
        }
    }
}

#Preview {
    SignUpView()
}
