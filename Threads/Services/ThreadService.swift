//
//  ThreadService.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/18/26.
//

import FirebaseFirestore
import Foundation

struct ThreadService {
    static func uploadThread(_ thread : Thread) async throws {
        let db = Firestore.firestore()
        try await db.collection("threads").addDocument(from: thread)
    }
    
    static func fetchThreads() async throws -> [Thread] {
        let snapShot = try await Firestore.firestore().collection("threads").order(by: "timeStamp", descending: true).getDocuments()
        var threads = [Thread]()
        
        for document in snapShot.documents {
            try threads.append(document.data(as: Thread.self))
        }
        return threads
    }
}
