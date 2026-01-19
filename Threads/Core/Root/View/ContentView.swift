//
//  ContentView.swift
//  Threads
//
//  Created by Sai Nikhil Varada on 1/13/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var sharedAuthInstance = AuthService.shared
    var body: some View {
        Group {
            if sharedAuthInstance.userSession != nil {
                ThreadsTabView()
            }
            else {
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
}
