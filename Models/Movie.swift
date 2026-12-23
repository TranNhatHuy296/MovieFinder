//
//  Movie.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//



import Foundation

struct Movie: Identifiable {
    let id = UUID()
    var title: String
    var releaseYear: Int
    var rating: Double
    var genre: MovieGenre
    var posterName: String
    var overview: String?
    var isFavorite: Bool
}
