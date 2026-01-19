//
//  UserCell.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import SwiftUI

struct UserCell: View {
    let user : User
    var body: some View {
        HStack{
            
            CircularProfilePicture(user: user, profilePictureSize: .small)
            
            VStack(alignment: .leading){
                // username here
                Text(user.username)
                    .fontWeight(.semibold)
                
                // Full Name here
                Text(user.fullName)
            }
            .font(.footnote)
            
            Spacer()
            
            Button {
                // Follow if already user is not following else unfollow on tap
                print("Following \(user.fullName)")
            } label: {
                Text("Follow")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                    .frame(width: 100, height: 32)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color(.systemGray))
                    }
            }
            
            
            
        }
        .padding(.horizontal)
    }
}

#Preview {
    UserCell(user: .mockData)
}
