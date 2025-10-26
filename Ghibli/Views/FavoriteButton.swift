//
//  FavoriteButton.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//


import SwiftUI

struct FavoriteButton: View {
    let filmID: String
    let favoriteVM: FavoriteViewModel
    
    var isFavorite: Bool {
        favoriteVM.isFavorite(filmID: filmID)
    }
    
    var body: some View {
        Button {
            favoriteVM.toggleFavorite(filmID: filmID)
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .foregroundStyle(isFavorite ? .pink : .gray)
                .imageScale(.large)
        }
        .buttonStyle(.plain)
    }
}