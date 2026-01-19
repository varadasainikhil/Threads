//
//  LoginViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import Combine
import Foundation

class LoginViewModel: ObservableObject {
    
    @Published var email : String = ""
    @Published var password: String = ""
    
    @MainActor
    func signIn() async throws{
        try await AuthService.shared.login(withEmail: email, password: password)
    }
    
    // Func: Resets the textfields
    @MainActor
    func resetTextFields(){
        email = ""
        password = ""
    }

}
