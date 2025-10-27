//
//  LoadingState.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import Foundation

enum LoadingState<T: Equatable>: Equatable {
    case idle
    case loading
    case loaded(T)
    case failed(String)
    
    var isLoading: Bool {
        if case .loading = self {
            return true
        } else {
            return false
        }
    }
    
    var data: T? {
        if case .loaded(let value) = self {
            return value
        } else {
            return nil
        }
    }
    
    var error: String? {
        if case .failed(let message) = self {
            return message
        } else {
            return nil
        }
    }
}
