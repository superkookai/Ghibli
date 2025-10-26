//
//  DefaultFavoriteStorage.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import Foundation

struct DefaultFavoriteStorage: FavoriteStorage {
    private let favoriteKey = "GhibliExplorer.FavoriteFilms"
    
    func load() -> Set<String> {
        Set(UserDefaults.standard.stringArray(forKey: favoriteKey) ?? [])
    }
    
    func save(favoriteIDs: Set<String>) {
        UserDefaults.standard.set(Array(favoriteIDs), forKey: favoriteKey)
    }
    
    
}
