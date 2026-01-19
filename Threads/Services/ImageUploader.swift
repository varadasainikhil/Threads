//
//  ImageUploader.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/17/26.
//

import Firebase
import FirebaseStorage
import Foundation

class ImageUploader{
    // Uploads the image to Firebase Storage under the bucket name - "profile_images/"
    static func uploadImage(_ image : UIImage) async throws -> String? {
        guard let imageData = image.jpegData(compressionQuality: 0.25) else {
            return nil
        }
        let filename = NSUUID().uuidString
        let storageRef = Storage.storage().reference(withPath: "/profile_images/\(filename)")
        
        do {
            let _ = try await storageRef.putDataAsync(imageData)
            let url = try await storageRef.downloadURL()
            print("Uploaded the image to the firebase storage bucket profile_images")
            return url.absoluteString
            
        }
        catch{
            print("DEBUG: Failed to upload image with error : \(error.localizedDescription)")
            return nil
        }
    }
}
