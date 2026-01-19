//
//  ProfileContentListView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/16/26.
//

import SwiftUI

struct ProfileContentListView: View {
    @State var selectedFilter : ProfileThreadFilter = .threads
    var body: some View {
        VStack{
            HStack{
                ForEach(ProfileThreadFilter.allCases) { filter in
                    VStack(alignment: .center){
                        Text(filter.title)
                            .font(.subheadline)
                            .fontWeight(selectedFilter == filter ? .semibold : .regular)
                            .frame(maxWidth: .infinity)
                        
                        
                        if filter == selectedFilter {
                            Rectangle()
                                .frame(maxWidth: .infinity)
                                .frame(height: 1)
                        }
                        else {
                            Rectangle()
                                .foregroundStyle(.clear)
                                .frame(maxWidth: .infinity)
                                .frame(height: 1)
                        }
                    }
                    .onTapGesture {
                        withAnimation(.interactiveSpring) {
                            selectedFilter = filter
                        }
                        
                    }
                }
            }
            .padding(.horizontal)
        }
        LazyVStack{
            ForEach(0...20, id: \.self) { thread in
                ThreadCell(thread: .mockData)
            }
            
            
        }
    }
}

#Preview {
    ProfileContentListView()
}
