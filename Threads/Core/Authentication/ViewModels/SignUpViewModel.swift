//
//  SignUpViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import Combine
import Foundation

class SignUpViewModel: ObservableObject {
    
    @Published var email : String = ""
    @Published var password: String = ""
    @Published var name: String = ""
    @Published var username: String = ""
    
    // Func: Signs the user using signUp function from AuthService
    @MainActor
    func signUp() async throws {
        try await AuthService.shared.signUp(withEmail: email, password: password, fullName: name, username: username)
    }
    
    // Func: Resets the textfields
    @MainActor
    func resetTextFields(){
        email = ""
        password = ""
        name = ""
        username = ""
    }
    
}
