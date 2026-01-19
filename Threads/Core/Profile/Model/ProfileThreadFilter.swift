//
//  ProfileThreadFilter.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import Foundation

enum ProfileThreadFilter : Int, CaseIterable, Identifiable {
    case threads
    case replies
    
    var title : String {
        switch self {
        case .threads : return "Threads"
        case .replies : return "Replies"
        }
    }
    
    var id : Int {
        return self.rawValue
    }
}

