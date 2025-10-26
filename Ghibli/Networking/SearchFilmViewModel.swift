//
//  SearchFilmViewModel.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import Foundation

@Observable
class SearchFilmViewModel {
    var state: LoadingState<[Film]> = .idle
    
    private var service: GhibliService
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch(for searchTerm: String) async {
        guard !searchTerm.isEmpty else {
            state = .idle
            return
        }
        
        self.state = .loading
        
        try? await Task.sleep(for: .milliseconds(500))
        guard !Task.isCancelled else { return }
        
        do {
            let films = try await service.searchFilm(for: searchTerm)
            self.state = .loaded(films)
        } catch let error as APIError {
            self.state = .failed(error.errorDescription ?? "Unknown Error")
        } catch {
            self.state = .failed(error.localizedDescription)
        }
    }
}
