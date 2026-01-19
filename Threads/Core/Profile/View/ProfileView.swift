//
//  Profile View.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ProfileView: View {
    @StateObject var viewModel = ProfileViewModel()
    @State var showingEditProfileSheet : Bool = false
    var body: some View {
        NavigationStack{
            ScrollView(showsIndicators: false){
                
                ProfileHeaderView(user: viewModel.currentUser)
                
                HStack{
                    Button {
                        // Edit Profile
                        showingEditProfileSheet = true
                    } label: {
                        Text("Edit Profile")
                            .font(.subheadline)
                            .foregroundStyle(.black)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .frame(height: 30)
                            .overlay {
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(.systemGray2))
                            }
                    }
                    
                    Button {
                        // Edit Profile
                    } label: {
                        Text("Share Profile")
                            .font(.subheadline)
                            .foregroundStyle(.black)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .frame(height: 30)
                            .overlay {
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(.systemGray2))
                            }
                    }
                    
                }
                .padding()
                
                ProfileContentListView()
                
            }
            .sheet(isPresented: $showingEditProfileSheet) {
                EditProfileView(user: viewModel.currentUser ?? .mockData)
                    .environmentObject(viewModel)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button{
                        // Sign out
                        AuthService.shared.signOut()
                    } label: {
                        Image(systemName: "line.3.horizontal")
                    }
                }
            }
        }
        
    }
}

#Preview {
    ProfileView()
}
