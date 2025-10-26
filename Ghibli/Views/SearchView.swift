//
//  SearchView.swift
//  Ghibli
//
//  Created by Weerawut Chaiyasomboon on 26/10/2568.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Text("Search View")
                .searchable(text: $searchText)
        }
    }
}

#Preview {
    SearchView()
}
