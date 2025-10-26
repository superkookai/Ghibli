//
//  ContentView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import SwiftUI

struct ContentView: View {
    @State private var filmsVM = FilmsViewModel()
    @State private var favoriteVM = FavoriteViewModel()
    
    var body: some View {
        TabView {
            Tab("Movies", systemImage: "movieclapper") {
                FilmsView(filmsVM: filmsVM, favoriteVM: favoriteVM)
            }
            
            Tab("Favorite", systemImage: "heart") {
                FavoritesView(filmsVM: filmsVM, favoriteVM: favoriteVM)
            }
            
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
            
            Tab(role: .search) {
                SearchView(favoriteVM: favoriteVM)
            }
        }
        .task {
            favoriteVM.load()
            await filmsVM.fetch()
        }
    }
}

#Preview {
    ContentView()
}
