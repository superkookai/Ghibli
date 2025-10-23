//
//  FilmDetailView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import SwiftUI

struct FilmDetailView: View {
    let film: Film
    
    @State private var filmDetailVM = FilmDetailViewModel()
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack {
                FilmImageView(urlPath: film.bannerImage)
                    .frame(height: 300)
                    .containerRelativeFrame(.horizontal)
                
                VStack(alignment: .leading) {
                    Text(film.title)
                    
                    Divider()
                    
                    Text("Characters")
                        .font(.title3)
                    
                    switch filmDetailVM.state {
                    case .idle:
                        EmptyView()
                    case .loading:
                        ProgressView {
                            Text("Loading...")
                        }
                    case .loaded(let people):
                        ForEach(people) { person in
                            Text(person.name)
                        }
                    case .error(let error):
                        Text(error)
                            .foregroundStyle(.pink)
                    }
                }
                .padding()
            }
        }
        .ignoresSafeArea()
        .task {
            await filmDetailVM.fetch(for: film)
        }
    }
}

#Preview {
    FilmDetailView(film: Film.example)
}
