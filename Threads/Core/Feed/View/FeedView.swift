//
//  FeedView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct FeedView: View {
    @StateObject var viewModel = FeedViewModel()
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                LazyVStack {
                    ForEach(viewModel.threads) { thread in
                        ThreadCell(thread: thread)
                    }
                }
            }
            .refreshable {
                print("DEBUG : Refresh the feed")
            }
            .navigationTitle("Threads")
            .navigationBarTitleDisplayMode(.inline)
        }
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                
                Button {
                    // Refresh the feed
                    Task{
                        await viewModel.fetchThreads()
                    }
                } label: {
                    Image(systemName: "arrow.counterclockwise")

                }
            }

        }
    }
}

#Preview {
    NavigationStack{
        FeedView()
    }
}
