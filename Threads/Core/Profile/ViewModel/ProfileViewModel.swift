//
//  ProfileViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import Combine
import Foundation

class ProfileViewModel : ObservableObject {
    @Published var currentUser : User?
    
    init(){
        setupSubscribers()
    }
    
    func setupSubscribers(){
        UserService.shared.$currentUser
            .assign(to: &$currentUser)
    }
}
    
