//
//  CustomTabBar.swift
//  War Card Game
//
//  Created by Rakshith Poojary on 1/9/26.
//

import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: AppTab

    var body: some View {
        HStack(spacing: 16) {
            tabButton(imageName: "cardwarslogo", title: Constants.cardWarsString, tab: .cardWars)
            tabButton(imageName: "back", title: Constants.blackJackString, tab: .blackjack)
        }
        .padding(2)
        .background(.ultraThinMaterial, in: Capsule())
        .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 2)
    }

    @ViewBuilder
    private func tabButton(imageName: String, title: String, tab: AppTab) -> some View {
        let isSelected = selectedTab == tab
        Button {
            selectedTab = tab
        } label: {
            HStack(spacing: 8) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                Text(title)
                    .font(.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .padding(.vertical, 18)
            .padding(.horizontal, 20)
            .foregroundStyle(isSelected ? Color.primary : Color.secondary)
            .background(
                isSelected ? Capsule().fill(.black.opacity(0.12)) : nil
            )
        }
    }
}

#Preview("CustomTabBar") {
    PreviewContainer()
}

private struct PreviewContainer: View {
    @State private var selection: AppTab = .cardWars

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.clear
                .ignoresSafeArea()
            CustomTabBar(selectedTab: $selection)
        }
    }
}

