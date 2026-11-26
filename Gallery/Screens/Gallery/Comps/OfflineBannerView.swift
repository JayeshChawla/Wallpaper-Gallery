//
//  OfflineBannerView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct OfflineBannerView: View {
    var body: some View {
        HStack(spacing: Constants.spacing) {
            Image(systemName: AppImages.Symbols.wifiSlash)
                .font(.system(size: Constants.iconSize, weight: .semibold))

            VStack(alignment: .leading, spacing: Constants.textSpacing) {
                Text(AppStrings.Gallery.offlineTitle)
                    .font(.system(size: Constants.titleSize, weight: .semibold))

                Text(AppStrings.Gallery.offlineMessage)
                    .font(.system(size: Constants.messageSize))
                    .foregroundStyle(Color(.bannerSecondaryText))
            }

            Spacer(minLength: .zero)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.vertical, Constants.verticalPadding)
        .background(
            Color(.offlineBanner),
            in: RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

private enum Constants {
    static let spacing: CGFloat = 10
    static let iconSize: CGFloat = 18
    static let textSpacing: CGFloat = 2
    static let titleSize: CGFloat = 14
    static let messageSize: CGFloat = 12
    static let horizontalPadding: CGFloat = 14
    static let verticalPadding: CGFloat = 12
    static let cornerRadius: CGFloat = 12
}

#Preview {
    OfflineBannerView()
        .padding()
}
