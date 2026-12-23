//
//  ExploreView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//


import SwiftUI

struct ExploreView: View {
    @State private var selectedGenre: MovieGenre = .all
    @State private var selectedTab = "Explore"

    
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
        ),
        Movie(
            title: "Inception",
            releaseYear: 2010,
            rating: 8.8,
            genre: .sciFi,
            posterName: "Inception",
            overview: nil,
            isFavorite: false
        ),
        Movie(
            title: "Titanic",
            releaseYear: 1997,
            rating: 7.9,
            genre: .romance,
            posterName: "Titanic",
            overview: nil,
            isFavorite: false
        )
    ]


    private var filteredMovies: [Movie] {
        selectedGenre == .all
        ? movies
        : movies.filter { $0.genre == selectedGenre }
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 23) {
                    HeaderView()

                    FeaturedMovieCard()

                    VStack(alignment: .leading, spacing: 13) {
                        Text("Browse Genres")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(.white)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 9) {
                                ForEach(MovieGenre.allCases) { genre in
                                    GenreChipView(
                                        genre: genre,
                                        isSelected: selectedGenre == genre
                                    ) {
                                        selectedGenre = genre
                                    }
                                }
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("Popular Movies")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundStyle(.white)

                            Spacer()

                            Button("See all") {}
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(Color(hex: "647CFF"))
                        }

                        LazyVGrid(
                            columns: [
                                GridItem(.flexible(), spacing: 12),
                                GridItem(.flexible(), spacing: 12)
                            ],
                            spacing: 14
                        ) {
                            ForEach(filteredMovies) { movie in
                                MovieCardView(movie: movie)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 15)
                .padding(.bottom, 25)
            }

            TabBarView(selectedTab: $selectedTab)
        }
        .background(Color(hex: "101116"))
        .preferredColorScheme(.dark)
    }
}
