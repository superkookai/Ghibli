//
//  Film.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import Foundation
import SwiftUI
import Playgrounds

struct Film: Codable, Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let description: String
    let director: String
    let producer: String
    
    let releaseYear: String
    let duration: String
    let image: String
    let bannerImage: String
    
    let people: [String]
    
    enum CodingKeys: String, CodingKey {
        case id,title,image,description,director,producer,people
        case bannerImage = "movie_banner"
        case releaseYear = "release_date"
        case duration = "running_time"
    }
    
    static var example: Film {
        MockGhibliService().fetchFilm()
    }
    
    static var examples: [Film] {
        MockGhibliService().fetchFilms()
    }
}


//#Playground {
//    let url = URL(string: "https://ghibliapi.vercel.app/films")!
//    
//    do {
//        let (data,response) = try await URLSession.shared.data(from: url)
//        let decoded = try JSONDecoder().decode([Film].self, from: data)
//    } catch {
//        print("DEBUG: Error")
//    }
//    
//}
