//
//  ThreadCreationViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/18/26.
//

import Combine
import FirebaseAuth
import Firebase
import Foundation

class ThreadCreationViewModel : ObservableObject {
    @Published var currentUser : User?
    @Published var caption : String = ""
    
    init() {
        setupSubscribers()
    }
    
    func setupSubscribers(){
        UserService.shared.$currentUser
            .assign(to: &$currentUser)
    }
    
    
    func uploadThread() async throws {
        guard let currentUserId = Auth.auth().currentUser?.uid else {return}
        let thread = Thread(ownerId: currentUserId, caption: caption, timeStamp: Timestamp(), likes: 0)
        try await ThreadService.uploadThread(thread)
    }

}
