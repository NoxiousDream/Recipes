//
//  ContentView.swift
//  Recipes
//
//  Created by Артём Лёвин on 07-12-2025.
//

import SwiftUI

struct MainView: View {
    @StateObject private var viewModel = MainViewModel()
    
    var body: some View {
        VStack {
            if viewModel.isSignedIn && !viewModel.currentUserId.isEmpty {
                AccountView(userId: viewModel.currentUserId)
            } else {
                TabView {
                    LoginView()
                        .tabItem {
                            Label("Login", systemImage: "person.cycle")
                        }
                    
                    RegisterView()
                        .tabItem {
                            Label("Register", systemImage: "person.badge.plus")
                        }
                }
            }
        }
    }
}

#Preview {
    MainView()
}
