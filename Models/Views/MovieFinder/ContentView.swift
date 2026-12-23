//
//  ContentView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//

import SwiftUI

struct ContentView: View {

    
    private let movies: [Movie] = [
        Movie(
            title: "Interstellar",
            releaseYear: 2014,
            rating: 8.7,
            genre: .sciFi,
            posterName: "Interstellar",
            overview: "A journey through space.",
            isFavorite: true
        ),
        Movie(
            title: "Avatar",
            releaseYear: 2022,
            rating: 7.6,
            genre: .action,
            posterName: "Avatar",
            overview: nil,
            isFavorite: false
        )
    ]


    var body: some View {
        NavigationStack {
            List(movies, id: \.title) { movie in
                VStack(alignment: .leading) {
                    Text(movie.title)
                        .font(.headline)

                    Text("Year: \(movie.releaseYear)")

                    Text("Rating: \(movie.rating)")
                }
            }
            .navigationTitle("Movie Finder")
        }
    }
}
