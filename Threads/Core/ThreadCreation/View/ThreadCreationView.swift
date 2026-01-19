//
//  UploadThreadview.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ThreadCreationView: View {
    @StateObject var viewModel = ThreadCreationViewModel()
    @Binding var selectedTabView : Int
    
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    CircularProfilePicture(user: viewModel.currentUser, profilePictureSize: .small)
                    
                    VStack(alignment: .leading){
                        // username here
                        Text(viewModel.currentUser?.fullName ?? "Loading")
                            .font(.footnote)
                            .fontWeight(.semibold)
                        
                        TextField("Start a Thread", text: $viewModel.caption)
                            .font(.footnote)
                    }
                    
                    if viewModel.caption != "" {
                        Button {
                            // Clear the thread body
                            viewModel.caption = ""
                        } label: {
                            Image(systemName: "xmark")
                                .foregroundStyle(.gray)
                        }
                    }
                }
                .padding()
                
                Spacer()
            }
            .navigationTitle("New Thread")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        // Cancel this sheet
                        selectedTabView = 0
                    } label: {
                        Text("Cancel")
                            .fontWeight(.semibold)
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Post this Thread and dismiss this sheet
                        Task{
                            try await viewModel.uploadThread()
                            selectedTabView = 0
                        }
                        
                    } label: {
                        Text("Post")
                            .fontWeight(.semibold)
                    }
                    .disabled(viewModel.caption.isEmpty)
                }
            }
        }
    }
}

#Preview {
    ThreadCreationView(selectedTabView: .constant(2))
}
