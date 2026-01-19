//
//  User.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import Foundation

struct User : Identifiable, Codable, Hashable{
    let id : String 
    let fullName : String
    let email : String
    let username : String
    var profileImage : String?
    var bio : String?
    var link : String?
    var isPrivateProfile : Bool = false
}


extension User {
    static var mockData : User {
        User(id: UUID().uuidString, fullName: "Sai Nikhil", email: "varadasainikhil@gmail.com", username: "varadasainikhil", link : nil, isPrivateProfile: false)
    }
}
