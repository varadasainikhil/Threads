//
//  FeedViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/18/26.
//

import Combine
import Foundation

class FeedViewModel : ObservableObject{
    @Published var currentUser : User?
    @Published var threads = [Thread]()
    
    init() {
        setupSubscribers()
        Task{
            try await fetchThreads()
        }
    }
    
    func setupSubscribers(){
        UserService.shared.$currentUser
            .assign(to: &$currentUser)
    }
    
    // Calls the ThreadService to fetch the threads
    func fetchThreads() async {
        do{
            self.threads = try await ThreadService.fetchThreads()
        }
        catch{
            print("Could not fetch threads from firebase.")
            print(error.localizedDescription)
        }
    }
}
