//
//  TabBarView.swift
//  MovieFinder
//
//  Created by admin on 23/12/26.
//


import SwiftUI

struct TabBarView: View {
    @Binding var selectedTab: String

    private let tabs: [(String, String)] = [
        ("Explore", "safari"),
        ("Search", "magnifyingglass"),
        ("Watchlist", "bookmark"),
        ("Profile", "person")
    ]

    var body: some View {
        HStack {
            ForEach(tabs, id: \.0) { tab in
                let selected = selectedTab == tab.0

                Button {
                    selectedTab = tab.0
                } label: {
                    VStack(spacing: 6) {
                        Image(systemName: tab.1)
                            .font(.system(size: 19))

                        Text(tab.0)
                            .font(.system(size: 10, weight: .medium))
                    }
                    .foregroundStyle(
                        selected ? Color(hex: "647CFF") : Color(hex: "9AA0B4")
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 13)
        .padding(.bottom, 25)
        .background(Color(hex: "20232D"))
    }
}
