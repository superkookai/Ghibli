//
//  FilmImageView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 23/10/2568.
//

import SwiftUI

struct FilmImageView: View {
    let url: URL?
    
    init(urlPath: String) {
        self.url = URL(string: urlPath)
    }
    
    init(url: URL?) {
        self.url = url
    }
    
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .empty:
                Color(white: 0.8)
                    .overlay {
                        ProgressView()
                            .controlSize(.large)
                    }
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure(let error):
                Text("Could not get image: \(error.localizedDescription)")
            @unknown default:
                fatalError()
            }
        }
        
    }
}

#Preview("Banner") {
    let url = URL.convertAssetImage(named: "bannerImage", extension: "jpg")
    FilmImageView(url: url)
        .frame(height: 300)
}

#Preview("Poster") {
    FilmImageView(url: URL.convertAssetImage(named: "posterImage", extension: "jpg"))
        .frame(height: 150)
}
