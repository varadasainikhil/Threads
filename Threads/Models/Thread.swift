//
//  Thread.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/18/26.
//

import FirebaseFirestore
import Foundation

struct Thread : Identifiable, Codable {
    @DocumentID var threadId : String?
    let ownerId : String
    let caption : String
    let timeStamp : Timestamp
    var likes : Int
    
    var id : String {
        return threadId ?? UUID().uuidString
    }
    
    var user : User?
}


extension Thread {
    static var mockData: Thread {
        Thread(ownerId: "Ruxvwrv7P0YgIQrJwyZXxjDuIO33", caption: "Test Thread", timeStamp: Timestamp(), likes: 2)
    }
}
