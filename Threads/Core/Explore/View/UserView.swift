//
//  Profile View.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct UserView: View {
    var user : User
    @State var selectedFilter : ProfileThreadFilter = .threads

    var body: some View {
        NavigationStack{
            ScrollView(showsIndicators: false){
                ProfileHeaderView(user: user)
                
                Button {
                    // Follow button if not followed, else unfollow button
                } label: {
                    Text("Follow")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .frame(height: 30)
                        .background(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .padding()
                
                ProfileContentListView()
            }
        }
    }
}

#Preview {
    UserView(user: .mockData)
}
