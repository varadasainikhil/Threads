//
//  ThreadsTabView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ThreadsTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(value: 0) {
                FeedView()
            } label: {
                Image(systemName: "house")
            }
            
            Tab(value: 1) {
                ExploreView()
            } label: {
                Image(systemName: "magnifyingglass")
            }
            
            Tab(value: 2) {
                Text("")
            } label: {
                Image(systemName: "plus")
            }
            
            Tab(value: 3) {
                ActivityView()
            } label: {
                Image(systemName: "heart")
            }
    
            Tab(value: 4) {
                ProfileView()
            } label: {
                Image(systemName: "person")
            }
        }
        .tint(.black)
        .sheet(isPresented: .constant(selectedTab == 2)) {
            // Change the tab view to FeedView
            selectedTab = 0
        } content: {
            ThreadCreationView(selectedTabView: $selectedTab, )
        }

    }
}

#Preview {
    ThreadsTabView()
}
