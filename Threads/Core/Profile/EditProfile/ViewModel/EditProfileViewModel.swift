//
//  EditProfileViewModel.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/17/26.
//

import Combine
import Foundation
import PhotosUI
import SwiftUI

class EditProfileViewModel : ObservableObject {
    
    @Published var fullName : String
    @Published var bio : String
    @Published var link : String
    @Published var isPrivateProfile : Bool
    
    @Published var selectedImage : PhotosPickerItem?{
        didSet {
            Task {
                await loadImage()
            }
        }
    }
    
    @Published var profileImage : Image?
    
    private var uiImage : UIImage?

    var user : User
    
    init(user : User){
        self.user = user
        self.fullName = user.fullName
        self.bio = user.bio ?? ""
        self.link = user.link ?? ""
        self.isPrivateProfile = user.isPrivateProfile
    }
    
    @MainActor
    func loadImage() async {
        guard let item = selectedImage else {return}
        
        guard let data = try? await item.loadTransferable(type: Data.self) else {return}
        guard let uiImage = UIImage(data: data) else {return}
        self.uiImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
        print("Loaded the selected image to just the UI")
    }
    
    // Add profilepic to the user model
    func updateUserData() async throws {
        try await updateProfileImage()
        try await UserService.shared.updateUserData(bio: bio, fullName: fullName, isPrivateProfile: isPrivateProfile, link: link)
        print("Successfully updated user data in firebase")
        
    }
    // Calls the ImageUploader service to upload the image to firebase storage, then calls the userService to link the imageUrl to the user collection.
    func updateProfileImage() async throws{
        guard let image = self.uiImage else {
            print("self.uiImage in the EditProfileViewModel is nil")
            return
        }
        guard let imageURL = try await ImageUploader.uploadImage(image) else {
            print("uploadImage function in the ImageUploaderin is returning nil")
            return
        }
        
        try await UserService.shared.updateUserProfileImage(withImageURL: imageURL)
        print("Profile pic uploaded and linked")
    }
    
}
