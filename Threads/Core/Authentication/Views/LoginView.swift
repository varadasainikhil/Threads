//
//  LoginView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationStack{
            
            VStack{
                Spacer()
                Image("threads-app-icon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .padding()
                
                VStack{
                    TextField("Enter your Email", text: $viewModel.email)
                        .textInputAutocapitalization(.never)
                        .modifier(ThreadsTextFieldModifier())
                    
                    SecureField("Enter your Password", text: $viewModel.password)
                        .modifier(ThreadsTextFieldModifier())
                }
                .padding(.horizontal)
                
                NavigationLink {
                    Text("Forgot Password")
                } label: {
                    Text("Forgot Password?")
                        .foregroundStyle(.black)
                        .font(.footnote)
                        .fontWeight(.semibold)
                        .padding(.vertical)
                        .padding(.trailing, 28)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                
                Button {
                    // Function to login from ViewModel
                    Task{
                        try await viewModel.signIn()
                    }
                    
                } label: {
                    Text("Login")
                        .modifier(ThreadsButtonModifier())
                }
                
                .padding(.horizontal)

                Spacer()
                
                Divider()
                
                NavigationLink {
                    SignUpView()
                        .navigationBarBackButtonHidden()
                } label: {
                    HStack(spacing: 3){
                        Text("Dont have an account? ")
                        Text("Sign up")
                            .fontWeight(.semibold)
                    }
                    .font(.footnote)
                    .foregroundStyle(.black)
                }
                .padding(.top)
                
            }
        }
    }
}

#Preview {
    LoginView()
}
