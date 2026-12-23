//
//  SwiftBasics.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//

import Foundation

func practiceVariables() {
    let movieName: String = "Interstellar"
    let releaseYear: Int = 2014
    let rating: Double = 8.7
    let isFavorite: Bool = true

    var viewCount: Int = 1000
    viewCount = 1500

    print(movieName)
    print(releaseYear)
    print(rating)
    print(isFavorite)
    print(viewCount)
}

func practiceConditions() {

    let score1: Double = 5.0
    let score2: Double = 7.0

    let average = (score1 + score2) / 2

    print("Average: \(average)")

    if average >= 8.0 {
        print("Excellent")
    } else if average >= 6.0 {
        print("Good")
    } else {
        print("Average")
    }
}

func practiceSwitch() {
    let genre = "Action"

    switch genre {
    case "Action":
        print("Action Movie")
    case "Comedy":
        print("Comedy Movie")
    case "Romance":
        print("Romance Movie")
    default:
        print("Other Movie")
    }
}

func practiceLoops() {
    let movies = [
        "Interstellar",
        "Avatar",
        "Inception",
        "Titanic"
    ]

    for movie in movies {
        print(movie)
    }
}

func calculateAverage(
    firstScore: Double,
    secondScore: Double
) -> Double {

    return (firstScore + secondScore) / 2
}

func practiceFunction() {
    let result = calculateAverage(
        firstScore: 8.0,
        secondScore: 9.0
    )

    print(result)
}

func practiceCollections() {

    // Array
    var movies = [
        "Avatar",
        "Interstellar",
        "Inception"
    ]

    movies.append("Titanic")

    for movie in movies {
        print(movie)
    }

    // Dictionary
    var movieInfo = [
        "title": "Interstellar",
        "director": "Christopher Nolan",
        "year": "2014"
    ]

    movieInfo["genre"] = "Sci-Fi"

    print(movieInfo["title"] ?? "Unknown")
}

func practiceOptional() {

    var overview: String? = nil

    overview = "A science fiction movie"

    if let description = overview {
        print(description)
    } else {
        print("No description available")
    }
}
