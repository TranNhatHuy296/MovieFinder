//
//  HeaderView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//


import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("MovieFinder")
                    .font(.system(size: 25, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color(hex: "647CFF"), Color(hex: "A58BFF")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )

                Text("Discover your next favorite movie")
                    .font(.system(size: 12))
                    .foregroundStyle(Color(hex: "9AA0B4"))
            }

            Spacer()

            Button(action: {}) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(Color(hex: "20232D"), in: Circle())
            }
        }
    }
}
