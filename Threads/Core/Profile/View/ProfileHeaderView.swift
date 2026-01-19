//
//  ProfileHeaderView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import SwiftUI

struct ProfileHeaderView: View {
    var user : User?
    
    init(user: User? = nil) {
        self.user = user
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack{
                VStack(alignment: .leading){
                    // Full Name of the User here
                    Text(user?.fullName ?? "")
                        .fontWeight(.semibold)
                        .font(.title2)
                    
                    // username here
                    Text(user?.username ?? "")
                        .font(.subheadline)
                    
                }
                
                Spacer()
                
                CircularProfilePicture(user: user, profilePictureSize: .large)
                
            }
            .padding(.top)
            
            // user bio here
            Text(user?.bio ?? "")
                .font(.callout)
                .foregroundStyle(.gray)
                .padding(.bottom, 5)
            
            // user's number of followers here
            Text("3.6 million followers")
                .font(.caption)
                .foregroundStyle(Color(.systemGray3))
            
        }
        .padding(.horizontal)
        
    }
}

#Preview {
    ProfileHeaderView()
}
