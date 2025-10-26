//
//  FavoritesView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import SwiftUI

struct FavoritesView: View {
    var filmsVM: FilmsViewModel
    var favoriteVM: FavoriteViewModel
    
    var films: [Film] {
        if case .loaded(let films) = filmsVM.state {
            return films.filter {
                favoriteVM.favoriteIDs.contains($0.id)
            }
        } else {
            return []
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if films.isEmpty {
                    ContentUnavailableView("No Favorite Films yet", systemImage: "heart")
                } else {
                    FilmListView(films: films, favoriteVM: favoriteVM)
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    let filmsVM = FilmsViewModel(service: MockGhibliService())
    let favoriteVM = FavoriteViewModel(service: MockFavoriteStorage())
    FavoritesView(filmsVM: filmsVM, favoriteVM: favoriteVM)
        .task {
            await filmsVM.fetch()
            favoriteVM.load()
        }
}
