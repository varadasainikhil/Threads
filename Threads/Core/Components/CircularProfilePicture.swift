//
//  CircularProfilePicture.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import Kingfisher
import SwiftUI


enum ProfilePictureSize{
    case xxSmall
    case xSmall
    case small
    case medium
    case large
    case xLarge
    
    var dimension: CGFloat {
        switch self {
        case .xxSmall : return 20
        case .xSmall : return 32
        case .small : return 20
        case .medium : return 48
        case .large : return 64
        case .xLarge : return 80
        }
    }
}

struct CircularProfilePicture: View {
    var user : User?
    var profilePictureSize : ProfilePictureSize
    var body: some View {
        if let imageURL = user?.profileImage{
            KFImage(URL(string: imageURL))
                .resizable()
                .scaledToFill()
                .frame(width: profilePictureSize.dimension, height: profilePictureSize.dimension)
                .clipShape(Circle())
            
        }
        else {
            Image(systemName: "person.fill")
                .resizable()
                .frame(width: profilePictureSize.dimension, height: profilePictureSize.dimension)
                .clipShape(Circle())
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    CircularProfilePicture(user: .mockData, profilePictureSize: .small)
}
