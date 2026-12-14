//
//  DescriptionScreen.swift
//  natto
//
//  Created by 佐川晴海 on 2019/04/13.
//  Copyright © 2019 佐川　晴海. All rights reserved.
//

import SwiftUI

// MARK: - SwiftUI Views

struct DescriptionPageView: View {
    let imageName: String
    let text: String
    let backgroundColor: Color

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 0) {
                backgroundColor
                    .frame(height: geo.size.height * 0.5)
                    .overlay(
                        Image(imageName)
                            .resizable()
                            .scaledToFit()
                            .padding(32)
                    )
                    .clipped()

                Color("background")
                    .overlay(
                        Text(text)
                            .font(.scaled(35, weight: .semibold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.leading)
                            .minimumScaleFactor(13.0 / 35.0)
                            .padding(.horizontal, 16)
                            .padding(.top, 16),
                        alignment: .topLeading
                    )
            }
        }
        .ignoresSafeArea()
    }
}

struct DescriptionScreen: View {
    let isRegularRegular: Bool
    @State private var currentPage = 0
    let onDismiss: () -> Void

    private var pages: [(image: String, text: String)] {
        let suffix = isRegularRegular ? "Ipad" : ""
        return [
            ("nattoTutorialOne", localizeString(key: LocalizeKeys.Description.one)),
            ("nattoTutorialTwo\(suffix)", localizeString(key: LocalizeKeys.Description.two)),
            ("nattoTutorialThree\(suffix)", localizeString(key: LocalizeKeys.Description.three)),
            ("nattoTutorialFour\(suffix)", localizeString(key: LocalizeKeys.Description.four)),
            ("nattoTutorialFive", localizeString(key: LocalizeKeys.Description.five)),
            ("nattoTutorialSix", localizeString(key: LocalizeKeys.Description.six)),
        ]
    }

    private let pageColors: [Color] = [
        .yellow,
        .green,
        .orange,
        Color(red: 0.353, green: 0.784, blue: 0.98),
        .pink,
        Color(.systemGray),
    ]

    var body: some View {
        ZStack(alignment: .top) {
            TabView(selection: $currentPage) {
                ForEach(Array(pages.enumerated()), id: \.offset) { idx, page in
                    DescriptionPageView(
                        imageName: page.image,
                        text: page.text,
                        backgroundColor: pageColors[idx]
                    )
                    .tag(idx)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()

            // Page indicator at bottom
            VStack {
                Spacer()
                HStack(spacing: 6) {
                    ForEach(0..<pages.count, id: \.self) { idx in
                        Circle()
                            .fill(idx == currentPage
                                ? Color(red: 0.9, green: 0, blue: 0.07)
                                : Color.gray.opacity(0.5))
                            .frame(width: 8, height: 8)
                            .animation(.easeInOut(duration: 0.2), value: currentPage)
                    }
                }
                .scaleEffect(2.0)
                .padding(.bottom, 40)
            }

            // Close button
            HStack {
                Spacer()
                Button(action: onDismiss) {
                    Image("close")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                }
                .buttonStyle(.plain)
                .padding(.top, 16)
                .padding(.trailing, 16)
            }
        }
        .background(Color(.systemBackground))
    }
}

#Preview("ページ単体") {
    DescriptionPageView(
        imageName: "nattoTutorialOne",
        text: "納豆をいっぱい食べよう！",
        backgroundColor: .yellow
    )
}

#Preview("チュートリアル全体") {
    DescriptionScreen(isRegularRegular: false, onDismiss: {})
}
