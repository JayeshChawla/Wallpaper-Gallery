//
//  StateMessageView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct StateMessageView: View {
    let systemImage: String
    let title: String
    let message: String
    var buttonTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: .zero) {
            Circle()
                .fill(Color.accentColor.opacity(Constants.iconBackgroundOpacity))
                .frame(width: Constants.iconCircleSize, height: Constants.iconCircleSize)
                .overlay {
                    Image(systemName: systemImage)
                        .font(.system(size: Constants.iconSize, weight: .medium))
                        .foregroundStyle(Color.accentColor)
                }

            Text(title)
                .font(.system(size: Constants.titleSize, weight: .bold))
                .foregroundStyle(Color(.textPrimary))
                .padding(.top, Constants.titleTopPadding)

            Text(message)
                .font(.system(size: Constants.messageSize))
                .foregroundStyle(Color(.textSecondary))
                .padding(.top, Constants.messageTopPadding)

            if let buttonTitle, let action {
                Button(action: action) {
                    Text(buttonTitle)
                        .font(.system(size: Constants.buttonTextSize, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, Constants.buttonHorizontalPadding)
                        .frame(height: Constants.buttonHeight)
                        .background(Color.accentColor, in: RoundedRectangle(cornerRadius: Constants.buttonCornerRadius, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, Constants.buttonTopPadding)
            }
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, Constants.horizontalPadding)
    }
}

private enum Constants {
    static let iconCircleSize: CGFloat = 96
    static let iconSize: CGFloat = 40
    static let iconBackgroundOpacity: Double = 0.12
    static let titleSize: CGFloat = 22
    static let titleTopPadding: CGFloat = 24
    static let messageSize: CGFloat = 15
    static let messageTopPadding: CGFloat = 10
    static let buttonTextSize: CGFloat = 16
    static let buttonHorizontalPadding: CGFloat = 32
    static let buttonHeight: CGFloat = 50
    static let buttonCornerRadius: CGFloat = 14
    static let buttonTopPadding: CGFloat = 28
    static let horizontalPadding: CGFloat = 40
}

#Preview {
    StateMessageView(
        systemImage: AppImages.Symbols.emptyGallery,
        title: AppStrings.Gallery.emptyTitle,
        message: AppStrings.Gallery.emptyMessage,
        buttonTitle: AppStrings.Gallery.tryAgain
    ) {}
}
