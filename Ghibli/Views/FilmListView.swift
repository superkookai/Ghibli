//
//  FilmListView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import SwiftUI

struct FilmListView: View {
    var films: [Film]
    var favoriteVM: FavoriteViewModel
    
    
    var body: some View {
        List(films) { film in
            NavigationLink(value: film) {
                FilmRowView(film: film, favoriteVM: favoriteVM)
            }
        }
        .listStyle(.plain)
        .navigationDestination(for: Film.self) { film in
            FilmDetailView(film: film, favoriteVM: favoriteVM)
        }
    }
}

private struct FilmRowView: View {
    let film: Film
    let favoriteVM: FavoriteViewModel
    
    var isFavorite: Bool {
        favoriteVM.isFavorite(filmID: film.id)
    }
    
    var body: some View {
        HStack(alignment: .top) {
            FilmImageView(urlPath: film.image)
                .frame(width: 100, height: 150)
            
            VStack(alignment: .leading) {
                HStack {
                    Text(film.title)
                        .bold()
                    
                    Spacer()
                    
                    FavoriteButton(filmID: film.id, favoriteVM: favoriteVM)
                }
                .padding(.bottom)
                
                Text("Directed by \(film.director)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text("Released: \(film.releaseYear)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.top)
        }
    }
}

#Preview {
    NavigationStack {
        let favoriteVM = FavoriteViewModel(service: MockFavoriteStorage())
        FilmListView(films: Film.examples, favoriteVM: favoriteVM)
            .task {
                favoriteVM.load()
            }
    }
    
}
