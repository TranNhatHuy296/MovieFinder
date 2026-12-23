//
//  MovieCardView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//



import SwiftUI
import UIKit

struct MovieCardView: View {
    let movie: Movie

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                poster
                    .frame(height: 230)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button(action: {}) {
                    Image(systemName: "heart")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(9)
                        .background(.black.opacity(0.55), in: Circle())
                }
                .padding(9)
            }

            Text(movie.title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
                .lineLimit(1)

            HStack {
                Text("\(movie.releaseYear) · \(movie.genre.rawValue)")
                    .foregroundStyle(Color(hex: "9AA0B4"))

                Spacer()

                Label(
                    String(format: "%.1f", movie.rating),
                    systemImage: "star.fill"
                )
                .foregroundStyle(Color(hex: "FFC857"))
            }
            .font(.system(size: 11))
        }
        .padding(8)
        .background(Color(hex: "20232D"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var poster: some View {
        Group {
            if let _ = UIImage(named: movie.posterName) {
                Image(movie.posterName)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    LinearGradient(
                        colors: [
                            Color(hex: "343B55"),
                            Color(hex: "151923")
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

                    Text(movie.title)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                }
            }
        }
        .frame(maxWidth: .infinity)
        .clipped()
    }
}

