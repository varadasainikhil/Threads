//
//  EditProfileView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/14/26.
//

import PhotosUI
import SwiftUI

struct EditProfileView: View {
    var user : User
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel : EditProfileViewModel
    
    init(user: User) {
        self.user = user
        _viewModel = StateObject(wrappedValue: EditProfileViewModel(user: user))
    }
    
    var body: some View {
        NavigationStack {
            ZStack{
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack{
                    // name and profile pic
                    HStack{
                        VStack(alignment: .leading){
                            Text("Name")
                                .fontWeight(.semibold)
                            
                            TextField("Enter your Full Name", text: $viewModel.fullName)
                        }
                        
                        Spacer()
                        
                        PhotosPicker(selection: $viewModel.selectedImage) {
                            if let image = viewModel.profileImage{
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 40, height: 40)
                                    .clipShape(Circle())
                            }
                            else {
                                CircularProfilePicture(user: user, profilePictureSize: .small)
                            }
                        }
                            
                    }
                    
                    Divider()
                    
                    HStack{
                        // Bio
                        VStack(alignment: .leading){
                            Text("Bio")
                                .fontWeight(.semibold)
                            
                            TextField("Enter Bio", text: $viewModel.bio)
                        }
                        
                        Spacer()
                    }
                    
                    Divider()
                    
                    // Textfield for Link
                    VStack(alignment: .leading){
                        Text("Link")
                            .fontWeight(.semibold)
                        
                        TextField("Add link", text: $viewModel.link)
                    }
                    
                    Divider()
                    
                    Toggle(isOn: $viewModel.isPrivateProfile) {
                        Text("Private Profile")
                            .fontWeight(.semibold)
                    }
                    
                }
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke()
                        .foregroundStyle(Color(.systemGray3))
                }
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding()
                
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        // Cancel
                        dismiss()
                    } label: {
                        Text("Cancel")
                            .fontWeight(.semibold)
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Done
                        Task{
                            try await viewModel.updateUserData()
                            dismiss()
                        }
                    } label: {
                        Text("Done")
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
}

#Preview {
    EditProfileView(user: .mockData)
}
