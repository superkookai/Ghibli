//
//  FavoriteStorage.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import Foundation

protocol FavoriteStorage {
    func load() -> Set<String>
    func save(favoriteIDs: Set<String>)
}
