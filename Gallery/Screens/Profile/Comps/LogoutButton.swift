//
//  LogoutButton.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct LogoutButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Constants.contentSpacing) {
                Image(systemName: AppImages.Symbols.logOut)
                
                Text(AppStrings.Profile.logOut)
            }
            .font(.system(size: Constants.textSize, weight: .semibold))
            .foregroundStyle(Color(.destructive))
            .frame(maxWidth: .infinity)
            .frame(height: Constants.height)
            .background(Color(.cardBackground), in: shape)
            .overlay {
                shape.strokeBorder(Color(.destructiveBorder), lineWidth: Constants.borderWidth)
            }
            .contentShape(shape)
        }
        .buttonStyle(.plain)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Constants.cornerRadius)
    }
}

private enum Constants {
    static let height: CGFloat = 54
    static let cornerRadius: CGFloat = 14
    static let borderWidth: CGFloat = 1
    static let contentSpacing: CGFloat = 10
    static let textSize: CGFloat = 17
}
