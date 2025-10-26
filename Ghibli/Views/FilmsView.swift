//
//  FilmsView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import SwiftUI

struct FilmsView: View {
    var filmsVM: FilmsViewModel
    var favoriteVM: FavoriteViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                switch filmsVM.state {
                case .idle:
                    Text("No Films Yet")
                case .loading:
                    ProgressView {
                        Text("Loading...")
                    }
                case .loaded(let films):
                    FilmListView(films: films, favoriteVM: favoriteVM)
                case .failed(let error):
                    Text(error)
                        .foregroundStyle(.pink)
                }
            }
            .navigationTitle("Ghibli Movies")
        }
    }
}

#Preview {
    let filmsVM = FilmsViewModel(service: MockGhibliService())
    let favoriteVM = FavoriteViewModel(service: MockFavoriteStorage())
    FilmsView(filmsVM: filmsVM, favoriteVM: favoriteVM)
        .task {
            await filmsVM.fetch()
        }
}
