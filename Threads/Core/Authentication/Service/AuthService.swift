//
//  AuthService.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/15/26.
//

import Combine
import FirebaseAuth
import FirebaseFirestore
import Foundation

class AuthService : ObservableObject{
    
    @Published var userSession : FirebaseAuth.User?
    
    static let shared = AuthService()
    
    init(){
        // Auth handler
        var _ = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.userSession = user
        }
    }
    
    // Func: Logs in the user with email/ password
    @MainActor
    func login(withEmail email: String, password: String) async throws {
        do{
            try await Auth.auth().signIn(withEmail: email, password: password)
            try await UserService.shared.fetchCurrentUser()
        }
        catch {
            print("Error : \(error.localizedDescription)")
        }
    }
    
    // Func: Signs up the user with email/ password
    @MainActor
    func signUp(withEmail email: String, password: String, fullName : String, username : String) async throws {
        do{
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            
            print("DEBUG: Created user \(result.user.uid)")
            
            try await uploadUser(id: result.user.uid, withEmail: email, fullName: fullName, username: username)
            
            print("DEBUG: User information uploaded to firebase")
            try await UserService.shared.fetchCurrentUser()
        }
        catch{
            print("DEBUG: Failed to create user with error : \(error.localizedDescription)")
        }
    }
    
    // Func: Uploads the user info to firestore database
    func uploadUser(id : String, withEmail email: String, fullName : String, username : String) async throws{
        do{
            let user = User(id : id, fullName: fullName, email: email, username: username)
            let db = Firestore.firestore()
            try db.collection("users").document(id).setData(from: user)
        }
        catch{
            print("Error : \(error.localizedDescription)")
        }
    }
    
    // Func: Signs out the user
    func signOut(){
        try? Auth.auth().signOut() // signs out on backend
        self.userSession = nil // this removes session locally and updates routing
        UserService.shared.currentUser = nil
    }
}
