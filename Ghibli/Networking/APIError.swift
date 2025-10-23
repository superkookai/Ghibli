//
//  APIError.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//


import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
    case networkError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            "URL Invalid"
        case .invalidResponse:
            "Invalid Response from Server"
        case .decodingError(let error):
            "Failed to decoded response: \(error.localizedDescription)"
        case .networkError(let error):
            "Network Error: \(error.localizedDescription)"
        }
    }
}
