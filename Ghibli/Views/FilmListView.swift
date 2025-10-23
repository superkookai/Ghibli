//
//  FilmListView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import SwiftUI

struct FilmListView: View {
    var filmsVM: FilmsViewModel
    
    var body: some View {
        NavigationStack {
            switch filmsVM.state {
            case .idle:
                Text("No Films Yet")
            case .loading:
                ProgressView {
                    Text("Loading...")
                }
            case .loaded(let films):
                List(films) { film in
                    NavigationLink(value: film) {
                        HStack {
                            FilmImageView(urlPath: film.image)
                                .frame(width: 100, height: 150)
                            Text(film.title)
                        }
                    }
                }
                .listStyle(.plain)
                .navigationDestination(for: Film.self) { film in
                    FilmDetailView(film: film)
                }
            case .error(let error):
                Text(error)
                    .foregroundStyle(.pink)
            }
        }
        .task {
            await filmsVM.fetch()
        }
    }
}

#Preview {
    
    FilmListView(filmsVM: FilmsViewModel(service: MockGhibliService()))
}
