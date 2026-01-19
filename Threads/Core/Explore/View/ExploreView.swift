//
//  ExploreView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ExploreView: View {
    @StateObject var viewModel = ExploreViewModel()
    @State private var searchText = ""
    var body: some View {
        NavigationStack{
            ScrollView {
                LazyVStack{
                    ForEach(viewModel.users) { user in
                        VStack{
                            NavigationLink {
                                UserView(user: user)
                            } label: {
                                VStack{
                                    UserCell(user: user)
                                    
                                    Divider()
                                        .padding(.horizontal)
                                        .padding(.vertical, 4)
                                }
                            }
                            
                            
                        }
                        
                    }
                }
                .padding(.top)
            }
            .searchable(text: $searchText, prompt: "Search")
            .navigationTitle("Search")
        }
    }
}

#Preview {
    ExploreView()
}
