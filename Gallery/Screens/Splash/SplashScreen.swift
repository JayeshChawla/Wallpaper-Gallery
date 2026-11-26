//
//  SplashScreen.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct SplashScreen: View {
    var body: some View {
        ZStack {
            Color(.appBackground)
                .ignoresSafeArea()

            brandContent
        }
        .overlay(alignment: .bottom) {
            LoaderView(text: AppStrings.Splash.checkingSignIn)
                .padding(.bottom, Constants.loaderBottomPadding)
        }
    }

    private var brandContent: some View {
        VStack(spacing: 0) {
            Image(AppImages.logo)
                .resizable()
                .scaledToFit()
                .frame(width: Constants.logoSize, height: Constants.logoSize)
                .accessibilityHidden(true)

            Text(AppStrings.Splash.appName)
                .font(.system(size: Constants.titleSize, weight: .bold))
                .tracking(Constants.titleTracking)
                .foregroundStyle(Color(.textPrimary))
                .padding(.top, Constants.titleTopPadding)

            Text(AppStrings.Splash.tagline)
                .font(.system(size: Constants.taglineSize))
                .foregroundStyle(Color(.textSecondary))
                .padding(.top, Constants.taglineTopPadding)
        }
    }
}

private enum Constants {
    static let logoSize: CGFloat = 88
    static let titleSize: CGFloat = 30
    static let titleTracking: CGFloat = -0.5
    static let titleTopPadding: CGFloat = 24
    static let taglineSize: CGFloat = 16
    static let taglineTopPadding: CGFloat = 8
    static let loaderBottomPadding: CGFloat = 64
}

#Preview {
    SplashScreen()
}
