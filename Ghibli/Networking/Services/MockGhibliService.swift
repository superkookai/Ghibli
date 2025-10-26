//
//  MockGhibliService.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import Foundation

struct MockGhibliService: GhibliService {
    
    private struct SampleData: Decodable {
        let films: [Film]
        let people: [Person]
    }
    
    private func loadSampleData() throws -> SampleData {
        guard let url = Bundle.main.url(forResource: "SampleData", withExtension: "json") else { throw APIError.invalidURL }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(SampleData.self, from: data)
        } catch let error as DecodingError {
            throw APIError.decodingError(error)
        } catch {
            throw APIError.networkError(error)
        }
    }
    
    //MARK: - Protocol Conformance
    func fetchFilms() async throws -> [Film] {
        let sampleData = try loadSampleData()
        return sampleData.films
    }
    
    func fetchPerson(from urlString: String) async throws -> Person {
        let sampleData = try loadSampleData()
        return sampleData.people.first!
    }
    
    func searchFilm(for searchTerm: String) async throws -> [Film] {
        let allFilms = try await fetchFilms()
        return allFilms.filter {
            $0.title.localizedStandardContains(searchTerm)
        }
    }
    
    //MARK: - Test/Preview
    func fetchFilm() -> Film {
        let sampleData = try! loadSampleData()
        return sampleData.films.first!
    }
    
    func fetchFilms() -> [Film] {
        let sampleData = try! loadSampleData()
        return sampleData.films
    }
}
