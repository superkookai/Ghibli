//
//  GhibliTests.swift
//  GhibliTests
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import Foundation
import Testing
@testable import Ghibli

struct GhibliTests {
    actor MockGhibliService: GhibliService {
        let mockFilms: [Film]
        let shouldThrowError: Bool
        let fetchDelay: Duration
        
        var fetchCallCount = 0
        var lastSearchQuery: String? = nil
        
        init(mockFilms: [Film], shouldThrowError: Bool = false, fetchDelay: Duration = .zero) {
            self.mockFilms = mockFilms
            self.shouldThrowError = shouldThrowError
            self.fetchDelay = fetchDelay
        }
        
        //MARK: - Protocol Conformance
        func fetchFilms() async throws -> [Film] {
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            if fetchDelay > .zero {
                try? await Task.sleep(for: fetchDelay)
            }
            return mockFilms
        }
        
        func searchFilm(for searchTerm: String) async throws -> [Film] {
            self.fetchCallCount += 1
            self.lastSearchQuery = searchTerm
            
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            
            if fetchDelay > .zero {
                try? await Task.sleep(for: fetchDelay)
            }
            
            if searchTerm.isEmpty {
                return mockFilms
            }
            
            return mockFilms.filter { @MainActor film in
                film.title.localizedStandardContains(searchTerm)
            }
        }
        
        func fetchPerson(from urlString: String) async throws -> Person {
            Person(id: "", name: "", gender: "", age: "", eyeColor: "", hairColor: "", films: [], species: "", url: "")
        }
    }
    
    // MARK: - Test Data
    let mockFilms = [
        Film(
            id: "1",
            title: "My Neighbor Totoro",
            description: "Two sisters discover Totoro",
            director: "Hayao Miyazaki",
            producer: "Isao Takahata",
            releaseYear: "1988",
            duration: "",
            image: "",
            bannerImage: "",
            people: []
        ),
        Film(
            id: "2",
            title: "Spirited Away",
            description: "A girl enters a spirit world",
            director: "Hayao Miyazaki",
            producer: "Toshio Suzuki",
            releaseYear: "2001",
            duration: "",
            image: "",
            bannerImage: "",
            people: []
        ),
        Film(
            id: "3",
            title: "Princess Mononoke",
            description: "A prince fights to save the forest",
            director: "Hayao Miyazaki",
            producer: "Toshio Suzuki",
            releaseYear: "1997",
            duration: "",
            image: "",
            bannerImage: "",
            people: []
        )
    ]

    @MainActor
    @Test func testInitialState() async throws {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmViewModel(service: service)
        
        #expect(viewModel.state.data == nil)
        
        if case .idle = viewModel.state {
            
        } else {
            Issue.record("Expect idle state")
        }
    }
    
    @MainActor
    @Test("Search with query results")
    func testSearchWithQuery() async throws {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        if case .loaded(let films) = viewModel.state {
            #expect(films.count == 1)
            #expect(films.first?.title == "My Neighbor Totoro")
        }
        
    }
    
    @MainActor
    @Test("Search results error")
    func testSearchWithError() async throws {
        let service = MockGhibliService(mockFilms: mockFilms, shouldThrowError: true)
        let viewModel = SearchFilmViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        #expect(viewModel.state.error != nil)
        
    }
    
    @MainActor
    @Test("Task Cancellation after API call prevent state update")
    func testCancellationAfterAPICall() async throws {
        let service = MockGhibliService(mockFilms: mockFilms, fetchDelay: .milliseconds(100))
        let viewModel = SearchFilmViewModel(service: service)
        
        let task = Task {
            await viewModel.fetch(for: "Totoro")
        }
        
        try? await Task.sleep(for: .milliseconds(50))
        task.cancel()
        
        await task.value
        
        let fetchCallCount = await service.fetchCallCount
        #expect(fetchCallCount == 1)
        
       
        let lastSearchQuery = await service.lastSearchQuery
        #expect(lastSearchQuery == "Totoro")
        
        #expect(viewModel.state == .idle)
    }

}
