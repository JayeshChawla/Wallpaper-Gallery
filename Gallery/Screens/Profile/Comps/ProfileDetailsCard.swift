//
//  ProfileDetailsCard.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct ProfileDetailsCard: View {
    var body: some View {
        VStack(spacing: .zero) {
            row(title: AppStrings.Profile.signedInWith, value: AppStrings.Profile.google)

            Divider()
                .overlay(Color(.divider))

            row(title: AppStrings.Profile.offlineImages, value: AppStrings.Profile.savedOnDevice)
        }
        .background(
            Color(.cardBackground),
            in: RoundedRectangle(cornerRadius: Constants.cornerRadius)
        )
    }

    private func row(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(Color(.textPrimary))
            
            Spacer()
            
            Text(value)
                .foregroundStyle(Color(.textSecondary))
        }
        .font(.system(size: Constants.textSize))
        .padding(Constants.rowPadding)
    }
}

private enum Constants {
    static let cornerRadius: CGFloat = 16
    static let textSize: CGFloat = 15
    static let rowPadding: CGFloat = 16
}
