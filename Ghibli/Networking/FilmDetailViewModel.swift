//
//  FilmDetailViewModel.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import Foundation
import Playgrounds

@Observable
class FilmDetailViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded([Person])
        case error(String)
    }
    var state: State = .idle
    
    private let service: GhibliService
    init(service: GhibliService = DefaultGhibliService()){
        self.service = service
    }
 
    func fetch(for film: Film) async {
        guard state != .loading else { return }
        state = .loading
        var loadedPeople: [Person] = []
        do {
            try await withThrowingTaskGroup(of: Person.self) { group in
                for personUrl in film.people {
                    group.addTask {
                        try await self.service.fetchPerson(from: personUrl)
                    }
                }
                
                for try await person in group {
                    loadedPeople.append(person)
                }
            }
            state = .loaded(loadedPeople)
        }catch let error as APIError {
            self.state = .error(error.errorDescription ?? "Unknown Error")
        } catch {
            self.state = .error("Unknown Error")
        }
    }
}


#Playground {
    let vm = FilmDetailViewModel()
    let film = MockGhibliService().fetchFilm()
    
    await vm.fetch(for: film)
    
    switch vm.state {
    case .idle:
        print("Idle")
    case .loading:
        print("Loading")
    case .loaded(let people):
        for person in people {
            print(person.name)
        }
    case .error(let error):
        print("Error: \(error)")
    }
}
