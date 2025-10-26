//
//  SearchView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import SwiftUI

struct SearchView: View {
    let favoriteVM: FavoriteViewModel
    
    @State private var searchText = ""
    @State private var searchVM = SearchFilmViewModel()
    
    init(favoriteVM: FavoriteViewModel) {
        self.favoriteVM = favoriteVM
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                switch searchVM.state {
                case .idle:
                    Text("Show Search here")
                case .loading:
                    ProgressView()
                case .loaded(let films):
                    FilmListView(films: films, favoriteVM: favoriteVM)
                case .failed(let error):
                    Text(error)
                }
            }
            .searchable(text: $searchText)
            .task(id: searchText) {
                await searchVM.fetch(for: searchText)
            }
        }
    }
}

#Preview {
    let favoriteVM = FavoriteViewModel(service: MockFavoriteStorage())
    SearchView(favoriteVM: favoriteVM)
}
