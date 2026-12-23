//
//  MovieGenre.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//


import Foundation

enum MovieGenre: String, CaseIterable, Identifiable {
    case all = "All"
    case action = "Action"
    case comedy = "Comedy"
    case romance = "Romance"
    case horror = "Horror"
    case sciFi = "Sci-Fi"
    case thriller = "Thriller"

    var id: String { rawValue }
}

