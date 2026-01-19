//
//  ThreadCell.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import SwiftUI

struct ThreadCell: View {
    var thread : Thread
    var body: some View {
        VStack{
            HStack(alignment: .top,spacing: 12){
                VStack{
                    // Profile Picture
                    CircularProfilePicture(user: .mockData , profilePictureSize: .small)
                    
                    Spacer()
                }
                
                
                VStack(alignment: .leading, spacing: 4){
                    HStack{
                        // username here
                        Text("lewis_hamilton")
                            .font(.footnote)
                            .fontWeight(.semibold)
                     
                        Spacer()
                        
                        // time since the thread has been posted
                        Text("10m")
                            .font(.caption)
                            .foregroundStyle(Color(.systemGray))
                        
                        
                        Button {
                            // Pop up menu
                        } label: {
                            Image(systemName: "ellipsis")
                                .foregroundStyle(.black)
                        }

                    }
                    // thread body here
                    Text(thread.caption)
                        .font(.callout)
                        .multilineTextAlignment(.leading)
                    
                    HStack(spacing: 16){
                        // Button to like the thread
                        Button {
                            // like the thread
                        } label: {
                            Image(systemName: "heart")
                        }
                        
                        // Button to comment on the thread
                        Button {
                            // comment the thread
                        } label: {
                            Image(systemName: "bubble.right")
                        }
                        
                        // Button to reshare the thread
                        Button {
                            // reshare the thread
                        } label: {
                            Image(systemName: "repeat")
                        }
                        
                        // Button to share the thread
                        Button {
                            // share the thread
                        } label: {
                            Image(systemName: "paperplane")
                        }

                    }
                    .foregroundStyle(.black)
                    .padding(.vertical, 8)
                }
                
                
            }
            .padding(.horizontal)
            .padding(.top)
            
            Divider()
        }

    }
}

#Preview {
    ThreadCell(thread: .mockData)
}
