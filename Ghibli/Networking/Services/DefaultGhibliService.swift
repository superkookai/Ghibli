//
//  DefaultGhibliService.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import Foundation

struct DefaultGhibliService: GhibliService {
    
    func fetch<T: Decodable>(from urlString: String, type: T.Type) async throws -> T {
        guard let url = URL(string: urlString) else { throw APIError.invalidURL }
        
        do {
            let (data,response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode)  else { throw APIError.invalidResponse }
            return try JSONDecoder().decode(type, from: data)
        } catch let error as DecodingError {
            throw APIError.decodingError(error)
        } catch let error as URLError {
            throw APIError.networkError(error)
        }
    }
    
    func fetchPerson(from urlString: String) async throws -> Person {
        return try await fetch(from: urlString, type: Person.self)
    }
    
    func fetchFilms() async throws -> [Film] {
        let urlSting = "https://ghibliapi.vercel.app/films"
        return  try await fetch(from: urlSting, type: [Film].self)
    }
    
    func searchFilm(for searchTerm: String) async throws -> [Film] {
        let allFilms = try await fetchFilms()
        return allFilms.filter { 
            $0.title.localizedStandardContains(searchTerm)
        }
    }
}
