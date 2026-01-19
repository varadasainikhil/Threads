//
//  ExploreViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import Combine
import Foundation

class ExploreViewModel : ObservableObject {
    @Published var users = [User]()
    
    init(){
        Task{
            try await fetchUsers()
        }
    }
    
    func fetchUsers() async throws {
        self.users = try await UserService.fetchUsers()
    }
}
