//
//  UserService.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import Combine
import FirebaseAuth
import FirebaseFirestore
import Foundation

class UserService : ObservableObject{
    @Published var currentUser : User?
    
    static let shared = UserService()
    
    init(){
        Task{
            try await fetchCurrentUser()
        }
    }

    // Fetches the current User from the collection users
    @MainActor
    func fetchCurrentUser() async throws {
        guard let uid = Auth.auth().currentUser?.uid else {
            print("Current user ID is nil")
            return
        }
        
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        
        let user = try snapshot.data(as: User.self)
        self.currentUser = user
        print("DEBUG: User is \(user)")
    }
    
    // Fetches all the users in the users collection except the current user
    static func fetchUsers() async throws-> [User]{
        
        guard let uid = Auth.auth().currentUser?.uid else {return [User]()}
        
        let db = Firestore.firestore()
        let snapShot = try await db.collection("users").getDocuments()
        
        var users = [User]()
        for document in snapShot.documents {
            try? users.append(document.data(as: User.self))
        }
        
        return users.filter({$0.id != uid})
    }
    
    // Updates the image url to the user model in the users collection
    func updateUserProfileImage(withImageURL imageURL : String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else {return}
        try await Firestore.firestore().collection("users").document(uid).updateData(["profileImage" : imageURL])
        
        self.currentUser?.profileImage = imageURL
        print("Added the profile picture link in the user model in the users collection.")
        try await self.fetchCurrentUser()
    }
    
    // Updates user data to the user document in the users collection
    func updateUserData(bio : String, fullName : String, isPrivateProfile : Bool, link : String) async throws{
        guard let currentUserId = Auth.auth().currentUser?.uid else {return}
        let db = Firestore.firestore()
        try await db.collection("users").document(currentUserId).updateData(["bio": bio, "fullName": fullName, "isPrivateProfile": isPrivateProfile, "link": link])
        try await self.fetchCurrentUser()
    }
}
