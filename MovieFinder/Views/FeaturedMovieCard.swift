//
//  FeaturedMovieCard.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//



import SwiftUI

struct FeaturedMovieCard: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottomLeading) {
                Image("Interstellar")
                    .resizable()
                    .scaledToFill()
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height
                    )
                    .clipped()

                LinearGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.35),
                        .black.opacity(0.9)
                    ],
                    startPoint: .center,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: 9) {
                    Text("FEATURED")
                        .font(.system(size: 10, weight: .bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Color(hex: "647CFF"),
                            in: Capsule()
                        )

                    Text("Interstellar")
                        .font(.system(size: 25, weight: .bold))

                    HStack(spacing: 10) {
                        Text("2014")
                        Text("Sci-Fi")

                        Label("8.7", systemImage: "star.fill")
                            .foregroundStyle(Color(hex: "FFC857"))
                    }
                    .font(.system(size: 12))

                    Button(action: {}) {
                        Label("Watch Now", systemImage: "play.fill")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 17)
                            .padding(.vertical, 9)
                            .background(
                                Color(hex: "647CFF"),
                                in: Capsule()
                            )
                    }
                }
                .foregroundStyle(.white)
                .padding(17)
            }
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
        .frame(height: 210)
    }
}

