//
//  GenreChipView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//


import SwiftUI

struct GenreChipView: View {
    let genre: MovieGenre
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(genre.rawValue)
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(isSelected ? .white : Color(hex: "9AA0B4"))
                .padding(.horizontal, 17)
                .padding(.vertical, 10)
                .background(
                    isSelected ? Color(hex: "647CFF") : Color(hex: "20232D"),
                    in: Capsule()
                )
        }
        .buttonStyle(.plain)
    }
}
